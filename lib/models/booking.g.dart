// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetBookingCollection on Isar {
  IsarCollection<Booking> get bookings => this.collection();
}

const BookingSchema = CollectionSchema(
  name: r'Booking',
  id: -5516437368766121305,
  properties: {
    r'advanceAmount': PropertySchema(
      id: 0,
      name: r'advanceAmount',
      type: IsarType.double,
    ),
    r'balanceDue': PropertySchema(
      id: 1,
      name: r'balanceDue',
      type: IsarType.double,
    ),
    r'bookingDate': PropertySchema(
      id: 2,
      name: r'bookingDate',
      type: IsarType.dateTime,
    ),
    r'checkedItems': PropertySchema(
      id: 3,
      name: r'checkedItems',
      type: IsarType.stringList,
    ),
    r'eventDate': PropertySchema(
      id: 4,
      name: r'eventDate',
      type: IsarType.dateTime,
    ),
    r'eventType': PropertySchema(
      id: 5,
      name: r'eventType',
      type: IsarType.byte,
      enumMap: _BookingeventTypeEnumValueMap,
    ),
    r'isBalancePaid': PropertySchema(
      id: 6,
      name: r'isBalancePaid',
      type: IsarType.bool,
    ),
    r'isSareeDraping': PropertySchema(
      id: 7,
      name: r'isSareeDraping',
      type: IsarType.bool,
    ),
    r'kitChecklist': PropertySchema(
      id: 8,
      name: r'kitChecklist',
      type: IsarType.stringList,
    ),
    r'location': PropertySchema(
      id: 9,
      name: r'location',
      type: IsarType.string,
    ),
    r'lookPreference': PropertySchema(
      id: 10,
      name: r'lookPreference',
      type: IsarType.string,
    ),
    r'notes': PropertySchema(
      id: 11,
      name: r'notes',
      type: IsarType.string,
    ),
    r'remainingBalance': PropertySchema(
      id: 12,
      name: r'remainingBalance',
      type: IsarType.double,
    ),
    r'specialItems': PropertySchema(
      id: 13,
      name: r'specialItems',
      type: IsarType.stringList,
    ),
    r'totalQuote': PropertySchema(
      id: 14,
      name: r'totalQuote',
      type: IsarType.double,
    ),
    r'travelFee': PropertySchema(
      id: 15,
      name: r'travelFee',
      type: IsarType.double,
    )
  },
  estimateSize: _bookingEstimateSize,
  serialize: _bookingSerialize,
  deserialize: _bookingDeserialize,
  deserializeProp: _bookingDeserializeProp,
  idName: r'id',
  indexes: {
    r'eventDate': IndexSchema(
      id: -2827469816326842607,
      name: r'eventDate',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'eventDate',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {
    r'client': LinkSchema(
      id: -251177984693832236,
      name: r'client',
      target: r'Client',
      single: true,
    )
  },
  embeddedSchemas: {},
  getId: _bookingGetId,
  getLinks: _bookingGetLinks,
  attach: _bookingAttach,
  version: '3.1.0+1',
);

int _bookingEstimateSize(
  Booking object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final list = object.checkedItems;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final list = object.kitChecklist;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final value = object.location;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lookPreference;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final list = object.specialItems;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  return bytesCount;
}

void _bookingSerialize(
  Booking object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.advanceAmount);
  writer.writeDouble(offsets[1], object.balanceDue);
  writer.writeDateTime(offsets[2], object.bookingDate);
  writer.writeStringList(offsets[3], object.checkedItems);
  writer.writeDateTime(offsets[4], object.eventDate);
  writer.writeByte(offsets[5], object.eventType.index);
  writer.writeBool(offsets[6], object.isBalancePaid);
  writer.writeBool(offsets[7], object.isSareeDraping);
  writer.writeStringList(offsets[8], object.kitChecklist);
  writer.writeString(offsets[9], object.location);
  writer.writeString(offsets[10], object.lookPreference);
  writer.writeString(offsets[11], object.notes);
  writer.writeDouble(offsets[12], object.remainingBalance);
  writer.writeStringList(offsets[13], object.specialItems);
  writer.writeDouble(offsets[14], object.totalQuote);
  writer.writeDouble(offsets[15], object.travelFee);
}

Booking _bookingDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Booking();
  object.advanceAmount = reader.readDouble(offsets[0]);
  object.bookingDate = reader.readDateTime(offsets[2]);
  object.checkedItems = reader.readStringList(offsets[3]);
  object.eventDate = reader.readDateTime(offsets[4]);
  object.eventType =
      _BookingeventTypeValueEnumMap[reader.readByteOrNull(offsets[5])] ??
          EventType.bridal;
  object.id = id;
  object.isBalancePaid = reader.readBool(offsets[6]);
  object.isSareeDraping = reader.readBool(offsets[7]);
  object.kitChecklist = reader.readStringList(offsets[8]);
  object.location = reader.readStringOrNull(offsets[9]);
  object.lookPreference = reader.readStringOrNull(offsets[10]);
  object.notes = reader.readStringOrNull(offsets[11]);
  object.specialItems = reader.readStringList(offsets[13]);
  object.totalQuote = reader.readDouble(offsets[14]);
  object.travelFee = reader.readDouble(offsets[15]);
  return object;
}

P _bookingDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readStringList(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (_BookingeventTypeValueEnumMap[reader.readByteOrNull(offset)] ??
          EventType.bridal) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    case 8:
      return (reader.readStringList(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readDouble(offset)) as P;
    case 13:
      return (reader.readStringList(offset)) as P;
    case 14:
      return (reader.readDouble(offset)) as P;
    case 15:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _BookingeventTypeEnumValueMap = {
  'bridal': 0,
  'party': 1,
  'other': 2,
};
const _BookingeventTypeValueEnumMap = {
  0: EventType.bridal,
  1: EventType.party,
  2: EventType.other,
};

Id _bookingGetId(Booking object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _bookingGetLinks(Booking object) {
  return [object.client];
}

void _bookingAttach(IsarCollection<dynamic> col, Id id, Booking object) {
  object.id = id;
  object.client.attach(col, col.isar.collection<Client>(), r'client', id);
}

extension BookingQueryWhereSort on QueryBuilder<Booking, Booking, QWhere> {
  QueryBuilder<Booking, Booking, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhere> anyEventDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'eventDate'),
      );
    });
  }
}

extension BookingQueryWhere on QueryBuilder<Booking, Booking, QWhereClause> {
  QueryBuilder<Booking, Booking, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> eventDateEqualTo(
      DateTime eventDate) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'eventDate',
        value: [eventDate],
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> eventDateNotEqualTo(
      DateTime eventDate) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'eventDate',
              lower: [],
              upper: [eventDate],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'eventDate',
              lower: [eventDate],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'eventDate',
              lower: [eventDate],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'eventDate',
              lower: [],
              upper: [eventDate],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> eventDateGreaterThan(
    DateTime eventDate, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'eventDate',
        lower: [eventDate],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> eventDateLessThan(
    DateTime eventDate, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'eventDate',
        lower: [],
        upper: [eventDate],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterWhereClause> eventDateBetween(
    DateTime lowerEventDate,
    DateTime upperEventDate, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'eventDate',
        lower: [lowerEventDate],
        includeLower: includeLower,
        upper: [upperEventDate],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension BookingQueryFilter
    on QueryBuilder<Booking, Booking, QFilterCondition> {
  QueryBuilder<Booking, Booking, QAfterFilterCondition> advanceAmountEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'advanceAmount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      advanceAmountGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'advanceAmount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> advanceAmountLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'advanceAmount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> advanceAmountBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'advanceAmount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> balanceDueEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'balanceDue',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> balanceDueGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'balanceDue',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> balanceDueLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'balanceDue',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> balanceDueBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'balanceDue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> bookingDateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bookingDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> bookingDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bookingDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> bookingDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bookingDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> bookingDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bookingDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> checkedItemsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'checkedItems',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'checkedItems',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'checkedItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'checkedItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'checkedItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'checkedItems',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'checkedItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'checkedItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'checkedItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'checkedItems',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'checkedItems',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'checkedItems',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'checkedItems',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> checkedItemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'checkedItems',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'checkedItems',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'checkedItems',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'checkedItems',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      checkedItemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'checkedItems',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventDateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'eventDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'eventDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'eventDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventTypeEqualTo(
      EventType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventType',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventTypeGreaterThan(
    EventType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'eventType',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventTypeLessThan(
    EventType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'eventType',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> eventTypeBetween(
    EventType lower,
    EventType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'eventType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> isBalancePaidEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isBalancePaid',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> isSareeDrapingEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isSareeDraping',
        value: value,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> kitChecklistIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'kitChecklist',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'kitChecklist',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kitChecklist',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kitChecklist',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kitChecklist',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kitChecklist',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'kitChecklist',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'kitChecklist',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'kitChecklist',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'kitChecklist',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kitChecklist',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'kitChecklist',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'kitChecklist',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> kitChecklistIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'kitChecklist',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'kitChecklist',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'kitChecklist',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'kitChecklist',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      kitChecklistLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'kitChecklist',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'location',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'location',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'location',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'location',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'location',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> locationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'location',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lookPreference',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      lookPreferenceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lookPreference',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lookPreference',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      lookPreferenceGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lookPreference',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lookPreference',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lookPreference',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      lookPreferenceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lookPreference',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lookPreference',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lookPreference',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> lookPreferenceMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lookPreference',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      lookPreferenceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lookPreference',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      lookPreferenceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lookPreference',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> remainingBalanceEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remainingBalance',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      remainingBalanceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remainingBalance',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      remainingBalanceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remainingBalance',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> remainingBalanceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remainingBalance',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> specialItemsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'specialItems',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'specialItems',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'specialItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'specialItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'specialItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'specialItems',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'specialItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'specialItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'specialItems',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'specialItems',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'specialItems',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'specialItems',
        value: '',
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'specialItems',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> specialItemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'specialItems',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'specialItems',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'specialItems',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'specialItems',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition>
      specialItemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'specialItems',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> totalQuoteEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalQuote',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> totalQuoteGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalQuote',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> totalQuoteLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalQuote',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> totalQuoteBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalQuote',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> travelFeeEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'travelFee',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> travelFeeGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'travelFee',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> travelFeeLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'travelFee',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> travelFeeBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'travelFee',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension BookingQueryObject
    on QueryBuilder<Booking, Booking, QFilterCondition> {}

extension BookingQueryLinks
    on QueryBuilder<Booking, Booking, QFilterCondition> {
  QueryBuilder<Booking, Booking, QAfterFilterCondition> client(
      FilterQuery<Client> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'client');
    });
  }

  QueryBuilder<Booking, Booking, QAfterFilterCondition> clientIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'client', 0, true, 0, true);
    });
  }
}

extension BookingQuerySortBy on QueryBuilder<Booking, Booking, QSortBy> {
  QueryBuilder<Booking, Booking, QAfterSortBy> sortByAdvanceAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advanceAmount', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByAdvanceAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advanceAmount', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByBalanceDue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'balanceDue', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByBalanceDueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'balanceDue', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByBookingDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookingDate', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByBookingDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookingDate', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByEventDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventDate', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByEventDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventDate', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByEventType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByEventTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByIsBalancePaid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBalancePaid', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByIsBalancePaidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBalancePaid', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByIsSareeDraping() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSareeDraping', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByIsSareeDrapingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSareeDraping', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByLookPreference() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lookPreference', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByLookPreferenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lookPreference', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByRemainingBalance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBalance', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByRemainingBalanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBalance', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByTotalQuote() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalQuote', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByTotalQuoteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalQuote', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByTravelFee() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelFee', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> sortByTravelFeeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelFee', Sort.desc);
    });
  }
}

extension BookingQuerySortThenBy
    on QueryBuilder<Booking, Booking, QSortThenBy> {
  QueryBuilder<Booking, Booking, QAfterSortBy> thenByAdvanceAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advanceAmount', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByAdvanceAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advanceAmount', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByBalanceDue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'balanceDue', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByBalanceDueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'balanceDue', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByBookingDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookingDate', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByBookingDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookingDate', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByEventDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventDate', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByEventDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventDate', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByEventType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByEventTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventType', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByIsBalancePaid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBalancePaid', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByIsBalancePaidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isBalancePaid', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByIsSareeDraping() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSareeDraping', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByIsSareeDrapingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSareeDraping', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByLookPreference() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lookPreference', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByLookPreferenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lookPreference', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByRemainingBalance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBalance', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByRemainingBalanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBalance', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByTotalQuote() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalQuote', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByTotalQuoteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalQuote', Sort.desc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByTravelFee() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelFee', Sort.asc);
    });
  }

  QueryBuilder<Booking, Booking, QAfterSortBy> thenByTravelFeeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelFee', Sort.desc);
    });
  }
}

extension BookingQueryWhereDistinct
    on QueryBuilder<Booking, Booking, QDistinct> {
  QueryBuilder<Booking, Booking, QDistinct> distinctByAdvanceAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'advanceAmount');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByBalanceDue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'balanceDue');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByBookingDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bookingDate');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByCheckedItems() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'checkedItems');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByEventDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'eventDate');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByEventType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'eventType');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByIsBalancePaid() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isBalancePaid');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByIsSareeDraping() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSareeDraping');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByKitChecklist() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kitChecklist');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByLocation(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'location', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByLookPreference(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lookPreference',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByRemainingBalance() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingBalance');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctBySpecialItems() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'specialItems');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByTotalQuote() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalQuote');
    });
  }

  QueryBuilder<Booking, Booking, QDistinct> distinctByTravelFee() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'travelFee');
    });
  }
}

extension BookingQueryProperty
    on QueryBuilder<Booking, Booking, QQueryProperty> {
  QueryBuilder<Booking, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Booking, double, QQueryOperations> advanceAmountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'advanceAmount');
    });
  }

  QueryBuilder<Booking, double, QQueryOperations> balanceDueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'balanceDue');
    });
  }

  QueryBuilder<Booking, DateTime, QQueryOperations> bookingDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bookingDate');
    });
  }

  QueryBuilder<Booking, List<String>?, QQueryOperations>
      checkedItemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'checkedItems');
    });
  }

  QueryBuilder<Booking, DateTime, QQueryOperations> eventDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eventDate');
    });
  }

  QueryBuilder<Booking, EventType, QQueryOperations> eventTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eventType');
    });
  }

  QueryBuilder<Booking, bool, QQueryOperations> isBalancePaidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isBalancePaid');
    });
  }

  QueryBuilder<Booking, bool, QQueryOperations> isSareeDrapingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSareeDraping');
    });
  }

  QueryBuilder<Booking, List<String>?, QQueryOperations>
      kitChecklistProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kitChecklist');
    });
  }

  QueryBuilder<Booking, String?, QQueryOperations> locationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'location');
    });
  }

  QueryBuilder<Booking, String?, QQueryOperations> lookPreferenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lookPreference');
    });
  }

  QueryBuilder<Booking, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<Booking, double, QQueryOperations> remainingBalanceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingBalance');
    });
  }

  QueryBuilder<Booking, List<String>?, QQueryOperations>
      specialItemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'specialItems');
    });
  }

  QueryBuilder<Booking, double, QQueryOperations> totalQuoteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalQuote');
    });
  }

  QueryBuilder<Booking, double, QQueryOperations> travelFeeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'travelFee');
    });
  }
}
