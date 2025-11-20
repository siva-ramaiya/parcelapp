import 'package:flutter/material.dart';

import '../../style/cus_color.dart';
import 'models/search_item.dart';

class SearchMenu extends StatefulWidget {
  const SearchMenu({super.key});

  @override
  State<SearchMenu> createState() => _SearchMenuState();
}

class _SearchMenuState extends State<SearchMenu> {
  final TextEditingController _controller = TextEditingController(text: 'Idly');
  final FocusNode _focusNode = FocusNode();
  final GlobalKey _filterKey = GlobalKey();

  bool _veg = true;
  bool _nonVeg = true;
  bool _timeSlot = false;
  bool _halal = false;
  bool _rating = false;

  final List<SearchItem> _searchResults = SearchItem.getSampleItems();
  final TextEditingController _searchController = TextEditingController();
  List<SearchItem> _filteredResults = [];

  @override
  void initState() {
    super.initState();
    _filteredResults = _searchResults;
    // Set up listener for search text changes
    _searchController.addListener(_onSearchChanged);
    // Request focus on the search field
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        _filteredResults = _searchResults;
      });
      return;
    }

    setState(() {
      _filteredResults = _searchResults.where((item) {
        return item.name.toLowerCase().contains(query) ||
            item.kitchenName.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _openFilterMenu() async {
    final RenderBox box =
        (_filterKey.currentContext!.findRenderObject() as RenderBox);
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    final Offset position = box.localToGlobal(Offset.zero, ancestor: overlay);
    final RelativeRect rect = RelativeRect.fromLTRB(
      position.dx,
      position.dy + box.size.height,
      overlay.size.width - position.dx - box.size.width,
      overlay.size.height - position.dy,
    );

    await showMenu(
      context: context,
      position: rect,
      color: const Color(0xFF184D2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      items: [
        _buildCheckItem('Veg', (v) => setState(() => _veg = v), _veg),
        _buildCheckItem('Non-Veg', (v) => setState(() => _nonVeg = v), _nonVeg),
        _buildCheckItem(
          'Time Slot',
          (v) => setState(() => _timeSlot = v),
          _timeSlot,
        ),
        _buildCheckItem('Halal', (v) => setState(() => _halal = v), _halal),
        _buildCheckItem('Rating', (v) => setState(() => _rating = v), _rating),
      ],
    );
  }

  PopupMenuItem _buildCheckItem(
    String label,
    ValueChanged<bool> onChanged,
    bool value,
  ) {
    return PopupMenuItem(
      padding: EdgeInsets.zero,
      child: StatefulBuilder(
        builder: (context, setLocal) {
          return CheckboxListTile(
            value: value,
            onChanged: (v) {
              if (v == null) return;
              setLocal(() {}); // update visual inside menu
              onChanged(v);
            },
            controlAffinity: ListTileControlAffinity.leading,
            dense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5 * 0.3,
            ),
            checkboxShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            checkColor: const Color(0xFF184D2E),
            activeColor: Colors.white,
            title: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 0.95,
                fontFamily: "Inter",
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchResultItem(BuildContext context, SearchItem item) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
        side: BorderSide(color: Colors.grey.shade100, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(5),
        onTap: () {
          Navigator.pushNamed(context, '/aboutmenu');
        },
        child: Padding(
          padding: EdgeInsets.all(5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Item image
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade100,
                  image: DecorationImage(
                    image: AssetImage(item.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 5),
              // Item details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Item name
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 1.0,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                        fontFamily: "Inter",
                      ),
                    ),
                    SizedBox(height: 5 * 0.3),
                    // Kitchen name
                    Text(
                      'From ${item.kitchenName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 0.85,
                        color: Colors.grey.shade600,
                        fontFamily: "Inter",
                      ),
                    ),
                    SizedBox(height: 5 * 0.8),
                    // Price and rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '₹${item.price.toInt()}',
                          style: TextStyle(
                            fontSize: 1.1,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                            fontFamily: "Inter",
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5 * 0.6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star,
                                color: Colors.amber.shade700,
                                size: 12 * 0.8,
                              ),
                              SizedBox(width: 5 * 0.2),
                              Text(
                                item.rating.toString(),
                                style: TextStyle(
                                  fontSize: 0.85,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.amber.shade900,
                                  fontFamily: "Inter",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Custom_Color.primaryColor,
        elevation: 0,
        title: Text(
          'Search dish, cuisine, or chef',
          style: TextStyle(
            fontSize: 12 + 2,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: "Inter",
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 12, color: Colors.white),
          onPressed: () {
            Navigator.pushNamed(context, '/mainscreen');
          },
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5 * 0.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5 * 0.5),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      focusNode: _focusNode,
                      textInputAction: TextInputAction.search,
                      style: TextStyle(fontSize: 12, fontFamily: "Inter"),
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey.shade500,
                          size: 12,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            Icons.filter_list,
                            color: Colors.grey.shade500,
                            size: 12,
                          ),
                          onPressed: _openFilterMenu,
                        ),
                        hintText: 'Search for dishes, cuisines or kitchens',
                        hintStyle: TextStyle(
                          fontSize: 0.9,
                          color: Colors.grey.shade500,
                          fontFamily: "Inter",
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 5 * 0.8,
                          horizontal: 5,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  _filteredResults.isEmpty
                      ? Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 12 * 3,
                                color: Colors.grey.shade400,
                              ),
                              SizedBox(height: 5),
                              Text(
                                'No results found',
                                style: TextStyle(
                                  fontSize: 1.2,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade700,
                                  fontFamily: "Inter",
                                ),
                              ),
                              SizedBox(height: 5 * 0.5),
                              Text(
                                'Try a different search term or check for typos',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 0.9,
                                  color: Colors.grey.shade500,
                                  fontFamily: "Inter",
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _filteredResults.length,
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 5),
                          itemBuilder: (context, index) {
                            final item = _filteredResults[index];
                            return _buildSearchResultItem(context, item);
                          },
                        ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
