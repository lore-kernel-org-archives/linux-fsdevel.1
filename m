Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.31.204.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420001;
	b=AejA8lpGkgo5eUBeeX1O6j3OkQn7Qak46M23ZrxTVvFcCTbaN+VZl1HPAeCM8qb08+ea
	 ul9IYZJgBiJTVviqreXZ0XSB3l7lgG030vvuhMoYGNOeA0jTdpmNWe28k3owKz3fAo3pA
	 CaEFyZZGy7h77hpU9dLfezM0oh6z55yyatoPnu81xzf7mrZF+EO9xmYrDhzI/RwbcI02p
	 aQCzmnD+XtRRTqL13aCcbYYEfXY4UnHJvbBYvIbJJvwCg7dIiCIQP3EIcdOIPyISTj9lK
	 SeFwAg/vI5YLEI8J9aKIh9W1uKl6U76AG9PE0SVn+MXwOrDoz30oe7gTE04oY8xjKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420001;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Autocrypt:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-Spamd-Result:
	 X-Spam-Status:X-Spamd-Bar;
	bh=esnI6aEIPW/v9KZ5gtXa98XiHZa9ykMGIltDzaSVeeg=;
	b=IuaD4zfQe3IhvK+xbIbPwuqiyv49kQraqoUMCA3ec6cyjT9ivYMuJWcLm1Z8c8elZb+/
	 gBLRhcIzQg8S/y4xypj7W1Ic3pRGChwlrZPFgTQeLBwHdwthW2hJHpluDQH6hUgi/6PTJ
	 VUDtgg7x4tDHygx0Avo+E0/k+aUWHNpjZONbQ+0zCPiTcvx/26RoZddalDLeC6DvUKeLR
	 OZP303KqS8yAbCKwzh0++KT3u613vJmdCHMn3dXAy8iMg9aMgVcnNHuhErs+cC3Y0AVg0
	 AdMBjuIxSygKdECmMzOXtNilGdjpdPrBTddFh6KJ48OnI279tRd/wZv/daRlcNQEy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nic.cz;
	spf=pass smtp.mailfrom=nic.cz;
	dkim=pass header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=D+RyK4Xl;
	arc=none smtp.remote-ip=217.31.204.67
Received: from mail.nic.cz (mail.nic.cz [217.31.204.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0142D606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0142D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nic.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nic.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=D+RyK4Xl
Received: from [IPV6:2a03:a900:1010:2810:2a40:4969:fd91:8bfc] (unknown [IPv6:2a03:a900:1010:2810:2a40:4969:fd91:8bfc])
	by mail.nic.cz (Postfix) with ESMTPSA id F01C01C3E70;
	Fri,  4 Dec 2026 22:33:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nic.cz; s=default;
	t=1796419989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	to:to:cc:cc:mime-version:mime-version:content-type:content-type:autocrypt:autocrypt;
	bh=esnI6aEIPW/v9KZ5gtXa98XiHZa9ykMGIltDzaSVeeg=;
	b=D+RyK4XlZ4uV9/psG98JvAdsKEsm7tNvTJXvyyQLuB3ZKqJ1o9h87Skw5ObXDdOo3gqiYX
	gF01VK2mDUDrgfouzMmTWcb8jFXSHIB9P/p9081objNufdANAFEkariGy5XYtpaKbltqai
	frnn4cPNZ7L312QYP2+rfpEfht9v3DM=
Authentication-Results: mail.nic.cz;
	auth=pass smtp.auth=erin.kalouskova@nic.cz smtp.mailfrom=erin.kalouskova@nic.cz
Message-ID: <910ce48a-c982-4c6f-91c3-ec723c3c4452@nic.cz>
Date: Fri, 4 Dec 2026 22:33:08 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: cs-CZ, en-NZ
To: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org
From: =?UTF-8?Q?Erin_Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
Subject: PROBLEM: listmount treats zero file descriptor as sentinel value
Autocrypt: addr=erin.kalouskova@nic.cz; keydata=
 xjMEaIy8uxYJKwYBBAHaRw8BAQdAXe/AWxLNWHuG/w4tPJ1avixJBhfCb/e9bOgUlvXl9ErN
 KUVyaW4gS2Fsb3Vza292w6EgPGVyaW4ua2Fsb3Vza292YUBuaWMuY3o+wpMEExYKADsWIQR/
 qgP5tlwAaJatwtk5kzn89e69zwUCaIy8uwIbAwULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIX
 gAAKCRA5kzn89e69z2n6AQCpZezq76ewY+z7oKebZkVQiSwwE3kzU3qVkzQIoEU5BwEA4WoI
 8Z7N3lrWaR3m2W2Ch0757Qx97gj1MvTv0ykalATOOARojLy7EgorBgEEAZdVAQUBAQdAPd/+
 0lDP5DOjTha3Lor/OJ0aM14aGPSePyaexJW3rEcDAQgHwngEGBYKACAWIQR/qgP5tlwAaJat
 wtk5kzn89e69zwUCaIy8uwIbDAAKCRA5kzn89e69z48UAP9Gc2T/eui552lvQEdQlFYSeQEm
 ZciUqQHo5Oj2QDZIqQEAsUQGbN/DmZH03kDbtPG8F4wIjSip1HDhf7JeHsnBmAU=
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------iobvuXg4cgHGzzIOjdxuYc2j"
X-Rspamd-Queue-Id: F01C01C3E70
X-Rspamd-Server: mail
X-Rspamd-Action: no action
X-Spamd-Result: default: False [1.00 / 16.00];
	BAYES_SPAM(3.10)[100.00%];
	SIGNED_PGP(-2.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	MIME_BASE64_TEXT(0.10)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:48926, ipnet:2a03:a900::/32, country:CZ];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	RCVD_COUNT_ZERO(0.00)[0];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[nic.cz:s=default];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	LOCAL_OUTBOUND(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	HAS_ATTACHMENT(0.00)[]
X-Spamd-Bar: +

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------iobvuXg4cgHGzzIOjdxuYc2j
Content-Type: multipart/mixed; boundary="------------6Ofxn0xz5vB1t03DYu1QzVxo";
 protected-headers="v1"; hp="clear"
Message-ID: <910ce48a-c982-4c6f-91c3-ec723c3c4452@nic.cz>
Date: Fri, 4 Dec 2026 22:33:08 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: cs-CZ, en-NZ
To: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org
From: =?UTF-8?Q?Erin_Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
Subject: PROBLEM: listmount treats zero file descriptor as sentinel value
Autocrypt: addr=erin.kalouskova@nic.cz; keydata=
 xjMEaIy8uxYJKwYBBAHaRw8BAQdAXe/AWxLNWHuG/w4tPJ1avixJBhfCb/e9bOgUlvXl9ErN
 KUVyaW4gS2Fsb3Vza292w6EgPGVyaW4ua2Fsb3Vza292YUBuaWMuY3o+wpMEExYKADsWIQR/
 qgP5tlwAaJatwtk5kzn89e69zwUCaIy8uwIbAwULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIX
 gAAKCRA5kzn89e69z2n6AQCpZezq76ewY+z7oKebZkVQiSwwE3kzU3qVkzQIoEU5BwEA4WoI
 8Z7N3lrWaR3m2W2Ch0757Qx97gj1MvTv0ykalATOOARojLy7EgorBgEEAZdVAQUBAQdAPd/+
 0lDP5DOjTha3Lor/OJ0aM14aGPSePyaexJW3rEcDAQgHwngEGBYKACAWIQR/qgP5tlwAaJat
 wtk5kzn89e69zwUCaIy8uwIbDAAKCRA5kzn89e69z48UAP9Gc2T/eui552lvQEdQlFYSeQEm
 ZciUqQHo5Oj2QDZIqQEAsUQGbN/DmZH03kDbtPG8F4wIjSip1HDhf7JeHsnBmAU=

--------------6Ofxn0xz5vB1t03DYu1QzVxo
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

V2hlbiBtbnRfbnNfZmQgaW4gbW50X2lkX3JlcSBpcyBzZXQgdG8gemVybyAod2hpY2ggaXMg
YSB2YWxpZCBmaWxlIGRlc2NyaXB0b3IpLCBpdCBnZXRzIGlnbm9yZWQgYW5kIGN1cnJlbnQg
bW91bnQgbmFtZXNwYWNlIGlzIHVzZWQgaW5zdGVhZC4gVGhpcyBiZWhhdmlvdXIgaXMgdmVy
eSBtdWNoIHVuZXhwZWN0ZWQsIGNvbnNpZGVyaW5nIHRoZXJlIGFyZSBmaWxlIGRlc2NyaXB0
b3Igc2VudGluZWwgdmFsdWVzIChuZWdhdGl2ZTsgZS5nLiAtMSkuDQoNCkFzIDAgZmlsZSBk
ZXNjcmlwdG9yIGlzIGFsbW9zdCBhbHdheXMgc3RkaW4sIHRoaXMgYnVnIGlzIHVubGlrZWx5
IHRvIGFwcGVhciBpbiByZWFsIHdvcmxkLg0KDQotLS0tLQ0KDQpFcmluIEthbG91c2tvdsOh
IDxlcmluLmthbG91c2tvdmFAbmljLmN6Pg0Kc2hlL3RoZXkNCg0KU3lzdGVtIERldmVsb3Bt
ZW50IFRlYW0sIFR1cnJpcywgQ1ouTklDIHoucy5wLm8uDQoNCi0tLS0tDQoNCkhlcmUsIGlz
IGF0dGFjaCBoYXN0ZWx5IHN0aXRjaGVkIHRvZ2V0aGVyIEMgZXhhbXBsZSAoY2MgLXN0ZD1n
bnUyMyk6DQoNCiNkZWZpbmUgX0dOVV9TT1VSQ0UNCg0KI2luY2x1ZGUgPHN0ZGxpYi5oPg0K
I2luY2x1ZGUgPHN0ZGRlZi5oPg0KI2luY2x1ZGUgPHN0ZGlvLmg+DQojaW5jbHVkZSA8c3Rk
aW50Lmg+DQojaW5jbHVkZSA8dW5pc3RkLmg+DQojaW5jbHVkZSA8cG9sbC5oPg0KI2luY2x1
ZGUgPHNjaGVkLmg+DQojaW5jbHVkZSA8c2lnbmFsLmg+DQojaW5jbHVkZSA8c3lzL2V2ZW50
ZmQuaD4NCiNpbmNsdWRlIDxzeXMvbW91bnQuaD4NCiNpbmNsdWRlIDxzeXMvaW9jdGwuaD4N
CiNpbmNsdWRlIDxzeXMvc3lzY2FsbC5oPg0KI2luY2x1ZGUgPGxpbnV4L3NjaGVkLmg+DQoj
aW5jbHVkZSA8bGludXgvbW91bnQuaD4NCiNpbmNsdWRlIDxsaW51eC9waWRmZC5oPg0KDQoj
ZGVmaW5lIGNvdW50b2YoQSkgc2l6ZW9mKEEpIC8gc2l6ZW9mKCooQSkpDQoNCnN0cnVjdCBt
bnRfaWRfcmVxIHsNCglfX3UzMiBzaXplOw0KCXVuaW9uIHsNCgkJX191MzIgbW50X25zX2Zk
Ow0KCQlfX3UzMiBtbnRfZmQ7DQoJfTsNCglfX3U2NCBtbnRfaWQ7DQoJX191NjQgcGFyYW07
DQoJX191NjQgbW50X25zX2lkOw0KfTsNCg0KaW5saW5lIHN0YXRpYyBpbnQNCnN5c19saXN0
bW91bnQoc3RydWN0IG1udF9pZF9yZXEgKnJlcSwgdWludDY0X3QgbW50X2lkc1tdLCBzaXpl
X3QgbiwgdW5zaWduZWQgbG9uZyBmbGFncykgew0KICAgICByZXR1cm4gc3lzY2FsbChTWVNf
bGlzdG1vdW50LCByZXEsIG1udF9pZHMsIG4sIGZsYWdzKTsNCn0NCg0KaW5saW5lIHN0YXRp
YyBpbnQNCnN5c19waWRmZF9vcGVuKHBpZF90IHBpZCwgdW5zaWduZWQgaW50IGZsYWdzKSB7
DQogICAgIHJldHVybiBzeXNjYWxsKFNZU19waWRmZF9vcGVuLCBwaWQsIGZsYWdzKTsNCn0N
Cg0KaW5saW5lIHN0YXRpYyBpbnQNCnN5c19waWRmZF9zZW5kX3NpZ25hbChpbnQgcGlkZmQs
IGludCBzaWcsIHNpZ2luZm9fdCAqaW5mbywgdW5zaWduZWQgaW50IGZsYWdzKSB7DQogICAg
IHJldHVybiBzeXNjYWxsKFNZU19waWRmZF9zZW5kX3NpZ25hbCwgcGlkZmQsIHNpZywgaW5m
bywgZmxhZ3MpOw0KfQ0KDQppbmxpbmUgc3RhdGljIGludA0Kc3lzX2Nsb25lMyhzdHJ1Y3Qg
Y2xvbmVfYXJncyAqY2xfYXJncywgc2l6ZV90IHNpemUpIHsNCiAgICAgcmV0dXJuIHN5c2Nh
bGwoU1lTX2Nsb25lMywgY2xfYXJncywgc2l6ZSk7DQp9DQoNCnN0YXRpYyBpbnQgZHVtbXlf
bW91bnQoKSB7DQogICAgIGF1dG8gY29uc3QgdG1wZnMgPSBmc29wZW4oInRtcGZzIiwgRlNP
UEVOX0NMT0VYRUMpOw0KICAgICBpZiAodG1wZnMgPCAwKSB7DQogICAgICAgICBwZXJyb3Io
ImZhaWxlZCB0byBtb3VudCB0bXBmcyIpOw0KICAgICAgICAgcmV0dXJuIC0xOw0KICAgICB9
DQoNCiAgICAgaWYgKGZzY29uZmlnKHRtcGZzLCBGU0NPTkZJR19DTURfQ1JFQVRFLCBudWxs
cHRyLCBudWxscHRyLCAwKSA8IDApIHsNCiAgICAgICAgIHBlcnJvcigiZnNjb25maWcgdG1w
ZnMiKTsNCiAgICAgICAgIHJldHVybiAtMTsNCiAgICAgfQ0KDQogICAgIGF1dG8gY29uc3Qg
cm9vdF9mZCA9IGZzbW91bnQodG1wZnMsIDAsIDApOw0KICAgICBpZiAocm9vdF9mZCA8IDAp
IHsNCiAgICAgICAgIHBlcnJvcigiZnNtb3VudCIpOw0KICAgICAgICAgcmV0dXJuIC0xOw0K
ICAgICB9DQoNCiAgICAgaWYgKG1vdmVfbW91bnQocm9vdF9mZCwgIiIsIEFUX0ZEQ1dELCAi
LyIsIE1PVkVfTU9VTlRfRl9FTVBUWV9QQVRIKSA8IDApIHsNCiAgICAgICAgIHBlcnJvcigi
bW92ZV9tb3VudCIpOw0KICAgICAgICAgcmV0dXJuIC0xOw0KICAgICB9DQoNCiAgICAgcmV0
dXJuIDA7DQp9DQoNCnN0YXRpYyBpbnQNCmluX2Rpc3NvY2lhdGVkX2NvbnRleHQoaW50IHRy
aWdnZXJfZmQpIHsNCiAgICAgaWYgKGR1bW15X21vdW50KCkgPCAwKSB7DQogICAgICAgICBy
ZXR1cm4gMTsNCiAgICAgfQ0KDQogICAgIGlmIChldmVudGZkX3dyaXRlKHRyaWdnZXJfZmQs
IDEpIDwgMCkgew0KICAgICAgICAgcGVycm9yKCJmYWlsZWQgdG8gbm90aWZ5IHBhcmVudCIp
Ow0KICAgICAgICAgcmV0dXJuIDE7DQogICAgIH0NCg0KICAgICBpZiAocG9sbCgoc3RydWN0
IHBvbGxmZCopIHt9LCAwLCAtMSkgPCAwKSB7DQogICAgICAgICBwZXJyb3IoInBvbGwiKTsN
CiAgICAgICAgIHJldHVybiAxOw0KICAgICB9DQoNCiAgICAgcmV0dXJuIDA7DQp9DQoNCnN0
YXRpYyBpbnQNCmNyZWF0ZV9lbXB0eV9uYW1lc3BhY2UoaW50IHRyaWdnZXJfZmQpIHsNCiAg
ICAgaW50IHBpZGZkID0gLTE7DQogICAgIHN0cnVjdCBjbG9uZV9hcmdzIGNsb25lX2FyZ3Mg
PSB7DQogICAgICAgICAuZmxhZ3MgPSBDTE9ORV9FTVBUWV9NTlROUyB8IENMT05FX1BJREZE
LA0KICAgICAgICAgLnBpZGZkID0gKF9fYWxpZ25lZF91NjQpJnBpZGZkLA0KICAgICB9Ow0K
DQogICAgIGludCByZXN1bHQgPSAtMTsNCg0KICAgICBzd2l0Y2ggKHN5c19jbG9uZTMoJmNs
b25lX2FyZ3MsIHNpemVvZihjbG9uZV9hcmdzKSkpIHsNCiAgICAgICAgIGNhc2UgLTE6DQog
ICAgICAgICAgICAgcGVycm9yKCJjbG9uZTMiKTsNCiAgICAgICAgICAgICByZXR1cm4gLTE7
DQogICAgICAgICBjYXNlIDA6DQogICAgICAgICAgICAgZXhpdChpbl9kaXNzb2NpYXRlZF9j
b250ZXh0KHRyaWdnZXJfZmQpKTsNCiAgICAgICAgIGRlZmF1bHQ6DQogICAgICAgICAgICAg
cmV0dXJuIHBpZGZkOw0KICAgICB9DQoNCiAgICAgcmV0dXJuIDA7DQp9DQoNCnN0YXRpYyBp
bnQNCmVudW1lcmF0ZV9tb3VudHNfaW5fbnNfYnlfZmQoaW50IG5zX2ZkKSB7DQogICAgIHBy
aW50ZigiRkQgPSAlZFxuIiwgbnNfZmQpOw0KDQogICAgIHVpbnQ2NF90IG1vdW50c1szMl07
DQogICAgIGF1dG8gY29uc3QgcmVzdWx0ID0gc3lzX2xpc3Rtb3VudCgNCiAgICAgICAgICYo
c3RydWN0IG1udF9pZF9yZXEpIHsNCiAgICAgICAgICAgICAuc2l6ZSAgICAgID0gTU5UX0lE
X1JFUV9TSVpFX1ZFUjEsDQogICAgICAgICAgICAgLm1udF9pZCAgICA9IExTTVRfUk9PVCwN
CiAgICAgICAgICAgICAucGFyYW0gICAgID0gMCwNCiAgICAgICAgICAgICAubW50X25zX2Zk
ID0gbnNfZmQsDQogICAgICAgICB9LA0KICAgICAgICAgbW91bnRzLA0KICAgICAgICAgY291
bnRvZihtb3VudHMpLA0KICAgICAgICAgMA0KICAgICApOw0KDQogICAgIGlmIChyZXN1bHQg
PCAwKSB7DQogICAgICAgICBwZXJyb3IoImxpc3Rtb3VudCIpOw0KICAgICAgICAgcmV0dXJu
IC0xOw0KICAgICB9DQoNCiAgICAgZm9yIChwdHJkaWZmX3QgaW5kZXggPSAwOyBpbmRleCA8
IHJlc3VsdDsgKytpbmRleCkgew0KICAgICAgICAgcHJpbnRmKCIlbHUsICIsIG1vdW50c1tp
bmRleF0pOw0KICAgICB9DQoNCiAgICAgcHV0cygiXG4iKTsNCg0KICAgICByZXR1cm4gMDsN
Cn0NCg0Kc3RhdGljIGludA0Ka2lsbF9wcm9jZXNzKGludCBwaWRmZCkgew0KICAgICBpZiAo
c3lzX3BpZGZkX3NlbmRfc2lnbmFsKHBpZGZkLCBTSUdLSUxMLCBudWxscHRyLCAwKSA8IDAp
IHsNCiAgICAgICAgIHBlcnJvcigia2lsbCIpOw0KICAgICAgICAgcmV0dXJuIC0xOw0KICAg
ICB9DQoNCiAgICAgcmV0dXJuIDA7DQp9DQoNCmludA0KbWFpbihpbnQgYXJnYywgY2hhciAq
YXJndltzdGF0aWMgYXJnY10pIHsNCiAgICAgYXV0byBjb25zdCB0cmlnZ2VyX2ZkID0gZXZl
bnRmZCgwLCBFRkRfQ0xPRVhFQyk7DQogICAgIGlmICh0cmlnZ2VyX2ZkIDwgMCkgew0KICAg
ICAgICAgcmV0dXJuIDE7DQogICAgIH0NCg0KICAgICBpbnQgY29uc3QgcHJvY2Vzc19mZCA9
IGNyZWF0ZV9lbXB0eV9uYW1lc3BhY2UodHJpZ2dlcl9mZCk7DQogICAgIGlmIChwcm9jZXNz
X2ZkIDwgMCkgew0KICAgICAgICAgcmV0dXJuIDE7DQogICAgIH0NCg0KICAgICBpZiAoZXZl
bnRmZF9yZWFkKHRyaWdnZXJfZmQsICYoZXZlbnRmZF90KSB7fSkgPCAwKSB7DQogICAgICAg
ICBwZXJyb3IoImV2ZW50ZmRfcmVhZCIpOw0KICAgICAgICAgZ290byBmYWlsX3Byb2Nlc3M7
DQogICAgIH0NCg0KICAgICBpbnQgbW91bnRfbnNfZmQgPSBpb2N0bChwcm9jZXNzX2ZkLCBQ
SURGRF9HRVRfTU5UX05BTUVTUEFDRSwgMCk7DQogICAgIGlmIChtb3VudF9uc19mZCA8IDAp
IHsNCiAgICAgICAgIHBlcnJvcigiZmFpbGVkIHRvIGdldCBtb3VudCBuYW1lc3BhY2Ugb2Yg
cHJvY2VzcyIpOw0KICAgICAgICAgZ290byBmYWlsX3Byb2Nlc3M7DQogICAgIH0NCg0KICAg
ICBpZiAoZW51bWVyYXRlX21vdW50c19pbl9uc19ieV9mZChtb3VudF9uc19mZCkgPCAwKSB7
DQogICAgICAgICBnb3RvIGZhaWxfcHJvY2VzczsNCiAgICAgfQ0KDQogICAgIGlmIChkdXAy
KG1vdW50X25zX2ZkLCAwKSA8IDApIHsNCiAgICAgICAgIHBlcnJvcigiZHVwMiIpOw0KICAg
ICAgICAgZ290byBmYWlsX3Byb2Nlc3M7DQogICAgIH0NCg0KICAgICBpZiAoZW51bWVyYXRl
X21vdW50c19pbl9uc19ieV9mZCgwKSA8IDApIHsNCiAgICAgICAgIGdvdG8gZmFpbF9wcm9j
ZXNzOw0KICAgICB9DQoNCiAgICAgaWYgKGtpbGxfcHJvY2Vzcyhwcm9jZXNzX2ZkKSA8IDAp
IHsNCiAgICAgICAgIHJldHVybiAxOw0KICAgICB9DQoNCiAgICAgcmV0dXJuIDA7DQoNCmZh
aWxfcHJvY2VzczoNCiAgICAgKHZvaWQpIGtpbGxfcHJvY2Vzcyhwcm9jZXNzX2ZkKTsNCiAg
ICAgcmV0dXJuIDE7DQp9DQoNCg0K

--------------6Ofxn0xz5vB1t03DYu1QzVxo--

--------------iobvuXg4cgHGzzIOjdxuYc2j
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQR/qgP5tlwAaJatwtk5kzn89e69zwUCaxMxlAUDAAAAAAAKCRA5kzn89e69z2Ce
AQDvDC9UixH4ZMyx3zV9UmqhkdL0LKkSXS+1SAN5cJX25QEA+Md9Z+/lDNzjxDwYHizhejreKa5a
0p/zzAPNeFWHFQw=
=l230
-----END PGP SIGNATURE-----

--------------iobvuXg4cgHGzzIOjdxuYc2j--
