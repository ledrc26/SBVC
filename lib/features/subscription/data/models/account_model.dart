import 'dart:convert';

AccountModel accountModelFromJson(String str) => AccountModel.fromJson(json.decode(str));

String accountModelToJson(AccountModel data) => json.encode(data.toJson());

class AccountModel {
    final String? type;
    final DateTime? planEndDate;
    final int? daysRemaining;

    const AccountModel({
        this.type,
        this.planEndDate,
        this.daysRemaining,
    });

    factory AccountModel.fromJson(Map<String, dynamic> json) => AccountModel(
        type: json["type"],
        planEndDate: json["planEndDate"] != null 
            ? DateTime.parse(json["planEndDate"]) 
            : null,
        daysRemaining: json["daysRemaining"],
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "planEndDate": "${planEndDate?.year.toString().padLeft(4, '0')}-${planEndDate?.month.toString().padLeft(2, '0')}-${planEndDate?.day.toString().padLeft(2, '0')}",
        "daysRemaining": daysRemaining,
    };
}