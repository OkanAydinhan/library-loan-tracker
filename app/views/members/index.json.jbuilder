# /members.json istegi icin tum uyeleri json dizisi olarak doner
json.array! @members, partial: "members/member", as: :member
