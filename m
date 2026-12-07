Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.97.212.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628153;
	b=JdSzL/IKRV9ST5PDjuTuvfOZXRa3rF2UloqFxsltXdFsY277oiAMFSslkaVcuLL3Dl4m
	 mcddKSOcrM0x05+vUB5/W7n8QmviUkHIqIlK12u2p8mvV7uydR41Jrj34V4OtlpZqnCQF
	 fvRlZZQHb1FvqxlWtjP3pPJVKJwxw42WMDZ5QgZr8FM9w29NX0fYnpETaDWyvAlF25k+9
	 oi1awsFFrIluWNZXup/jLYQfOD/CBcYy7Wl4cK7eqpmgc+VAT0QSpbll9xg13MzBkeaPt
	 sj54kh9X5dPUH+q4yFVbsqK7ZTF/Z68E+xdrs5PXIeibsm1m1+PoqFsE5Krfsca2vaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:X-FN-MUUID:
	 X-Scan-TS;
	bh=xvNWlCnSDS6O5YLhhV83Z977RKDviZ/1lIduxe0eOMc=;
	b=cpij1ZS5XiSq1s/jbGAxlheptx1KMSCp9e/r1zJfah+THtt2TswJnGeobUcXwqHAIbgg
	 Y5WxQcZSmMkh/LnRWLbiWRqOcYlywUWvfs+qtEU3mjhQloDTWBSzOlXz5jZPUM80qxQgX
	 rVqm7YNaskcBmw3vmrwtpvTgo5qMFbZXPU+Y9CouBLlIACoXQt0EMjR47rJaYPOi6BIKo
	 GlBQO20pBeWha23d9+iEuJXHry/54wf5u4bDmIAJdM2k27705BtH6+0MwpWKc7a+NV/Tw
	 CcQq1bfFN+ZMXTICZkgTwrFIS3dZoFwMLmNuZiCybRLqhGqeudi6csvhZtRNDw62mtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=freenet.de;
	spf=pass smtp.mailfrom=freenet.de;
	dkim=pass header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=vt78BPH3;
	arc=none smtp.remote-ip=194.97.212.11
Received: from mout.freenet.de (mout.freenet.de [194.97.212.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAD9606A31D;
	Mon,  7 Dec 2026 07:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDAD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=freenet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=freenet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=vt78BPH3
Received: from [2001:748:400:2319::4] (helo=sub5.mail.fnrz.de)
	by mout3.mail.fnrz.de with esmtpa (ID hraschke@freenet.de) (port 25) (Exim 4.98.2 #2)
	id 1xaT3F-0000000Dndb-3U8O;
	Mon, 07 Dec 2026 08:22:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=freenet.de;
	s=mjaymdexmjqk; h=Content-Type:In-Reply-To:From:References:Cc:To:Subject:
	Reply-To:MIME-Version:Date:Message-ID:Sender:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=xvNWlCnSDS6O5YLhhV83Z977RKDviZ/1lIduxe0eOMc=; b=vt78BPH3QyYU3AL89zAWt0hRwv
	/NeES2cBDZvzL/DJgq6wKTE8tueLEE/AkAgIsMuZGaoKoKMUAEfdvxPcTDLaZRtkyjum2b0rRa0tr
	WEpQSPYSC4S8T/KwpuSO0rZrfodRNDYwxqj7nJZNReoR/Aywj2kDvDr7Gm4hj/HZf5LmV0mBQLVxF
	j5qjQGtefunVwav6Ld4QbVEbUuiT3lofbzslQHnFl7GK4ejN8PEh4jHXygRMQy9e0dLtweF+v5FZu
	JHLqF89IuK2dMibbcjbvnk9pM0SOmvVRbwUZPVuTpIxGodWtzajAb0LwysODdZrjW/KAkuKzYZA2b
	C8CDe6Qw==;
Authentication-Results: freenet.de;
	iprev=pass (ip-109-41-112-111.web.vodafone.de) smtp.remote-ip=109.41.112.111;
	auth=pass (PLAIN) smtp.auth=hraschke@freenet.de
Received: from ip-109-41-112-111.web.vodafone.de ([109.41.112.111]:34596 helo=[192.168.178.20])
	by sub5.mail.fnrz.de with esmtpsa (ID hraschke@freenet.de) (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (port 587) (Exim 4.98.2 #2)
	id 1xaT3F-0000000DUE1-2P6E;
	Mon, 07 Dec 2026 08:22:21 +0100
Message-ID: <c204f41b-0f43-478b-8607-2accbad09f59@freenet.de>
Date: Mon, 7 Dec 2026 08:22:17 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: hrprv@freenet.de
Subject: Re: [PATCH 7.3 338/742] drm/i915/cdclk: Ignore SWF18 in SKL CDCLK
 sanitization
To: "Barry K. Nathan" <barryn@pobox.com>, Sasha Levin <sashal@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?=
 <ville.syrjala@linux.intel.com>, Mika Kahola <mika.kahola@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 regressions@lists.linux.dev, hrprv@freenet.de
References: <1909629e-0e1e-4642-93b1-1996459f7616@pobox.com>
 <2026-12-06-1-daily-reply-0018@kernel.org>
 <09aed2a3-bf4e-43b0-822b-f0dffaa86207@pobox.com>
Content-Language: de-DE
From: "h.raschke" <hraschke@freenet.de>
Autocrypt: addr=hraschke@freenet.de; keydata=
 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
 enBkuYbi4WcN/fiwEsdKKQ==
In-Reply-To: <09aed2a3-bf4e-43b0-822b-f0dffaa86207@pobox.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------cV4O21Qn4KdaEvyTCe0jE9Dw"
X-FN-MUUID: 17966281410BCEC745A55AO
X-Scan-TS: Mon, 07 Dec 2026 08:22:21 +0100

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------cV4O21Qn4KdaEvyTCe0jE9Dw
Content-Type: multipart/mixed; boundary="------------X2U3aXBH02nCD10oApeqi0Fi";
 protected-headers="v1"; hp="clear"
Message-ID: <c204f41b-0f43-478b-8607-2accbad09f59@freenet.de>
Date: Mon, 7 Dec 2026 08:22:17 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: hrprv@freenet.de
Subject: Re: [PATCH 7.3 338/742] drm/i915/cdclk: Ignore SWF18 in SKL CDCLK
 sanitization
To: "Barry K. Nathan" <barryn@pobox.com>, Sasha Levin <sashal@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?=
 <ville.syrjala@linux.intel.com>, Mika Kahola <mika.kahola@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 regressions@lists.linux.dev, hrprv@freenet.de
References: <1909629e-0e1e-4642-93b1-1996459f7616@pobox.com>
 <2026-12-06-1-daily-reply-0018@kernel.org>
 <09aed2a3-bf4e-43b0-822b-f0dffaa86207@pobox.com>
Content-Language: de-DE
From: "h.raschke" <hraschke@freenet.de>
Autocrypt: addr=hraschke@freenet.de; keydata=
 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
 enBkuYbi4WcN/fiwEsdKKQ==
In-Reply-To: <09aed2a3-bf4e-43b0-822b-f0dffaa86207@pobox.com>

--------------X2U3aXBH02nCD10oApeqi0Fi
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SSBhcHBsaWVkIHRoaXMgcGF0Y2ggb24gdG9wIG9mIDcuMy44IGFuZCB0ZXN0ZWQgaXQgb24g
bXkgTGF0aXR1ZGUtNzQ4MCANCihTa3lsYWtlIGk3KS4NClRoZSBpc3N1ZSBpcyByZXNvbHZl
ZCBhbmQgbm8gcmVncmVzc2lvbnMgb2NjdXJyZWQgZHVyaW5nIHN1c3BlbmQvcmVzdW1lIA0K
KHMzICYgdW5wbHVnZ2luZyBhbmQgcGx1Z2dpbmcgd2QxNSBkb2NrIHZpYSB1c2ItYykuDQoN
ClRlc3RlZC1ieTogSG9sZ2VyIFJhc2Noa2UgPGhyYXNjaGtlQGZyZWVuZXQuZGU+DQoNCkFt
IDA3LjEyLjI2IHVtIDAzOjUwIHNjaHJpZWIgQmFycnkgSy4gTmF0aGFuOg0KPiBPbiAxMi82
LzI2IDE6MjQgUE0sIFNhc2hhIExldmluIHdyb3RlOg0KPj4+IGdpdCBiaXNlY3Qgc2F5czoN
Cj4+PiAjIGZpcnN0IGJhZCBjb21taXQ6IFszOWZkYzk0ZWNlZDZmNDJmZDI1YzIxZTczNDQw
MTIyNjJkYzc0M2MyXSANCj4+PiBkcm0vaTkxNS9jZGNsazogSWdub3JlIFNXRjE4IGluIFNL
TCBDRENMSyBzYW5pdGl6YXRpb24NCj4+Pg0KPj4+IFdoZW4gSSByZXZlcnQgdGhpcyBwYXRj
aCBvbiA3LjMuOCwgdGhlIHNwbGF0IG5vIGxvbmdlciBoYXBwZW5zLg0KPj4NCj4+IFZpbGxl
IHBvc3RlZCBhIGZpeCBmb3IgdGhpcywgImRybS9pOTE1L2NkY2xrOiBJZ25vcmUgdGhlIERQ
TEwwIG92ZXJyaWRlDQo+PiBiaXQgb24gU0tML2Rlcml2YXRpdmVzIjoNCj4+DQo+PiBodHRw
czovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEyMDQyMzE3MjAuOTIyLTEtdmlsbGUuc3ly
amFsYUBsaW51eC5pbnRlbC5jb20vIA0KPj4NCj4+DQo+PiBJdCBpc24ndCBpbiBtYWlubGlu
ZSB5ZXQuIENvdWxkIHlvdSB0cnkgaXQgb24gdG9wIG9mIDcuMy44IGFuZCBzZWUgaWYNCj4+
IGl0IGZpeGVzIHRoZSBzcGxhdCBvbiBTMyByZXN1bWU/IEknZCByYXRoZXIgdGFrZSB0aGF0
IGZpeCBmb3IgNy4zIG9uY2UNCj4+IGl0IGxhbmRzIHRoYW4gcmV2ZXJ0IHRoaXMgb25lLg0K
Pg0KPiBJIGp1c3QgdGVzdGVkICJkcm0vaTkxNS9jZGNsazogSWdub3JlIHRoZSBEUExMMCBv
dmVycmlkZSBiaXQgb24NCj4gU0tML2Rlcml2YXRpdmVzIiBvbiB0b3Agb2YgNy4zLjggYW5k
IGl0IHN1Y2Nlc3NmdWxseSBmaXhlcyB0aGUNCj4gc3BsYXQgZm9yIG1lLg0KPg0KPiBUZXN0
ZWQtYnk6IEJhcnJ5IEsuIE5hdGhhbiA8YmFycnluQHBvYm94LmNvbT4NCj4NCg0KX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KDQpEaWVzZSBF
bWFpbCBpc3QgT3BlblBHUCBzaWduaWVydC4NCg0KDQoNCg==

--------------X2U3aXBH02nCD10oApeqi0Fi--

--------------cV4O21Qn4KdaEvyTCe0jE9Dw
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEzSQbz8nCL+9z+wbykx40uCg/nzUFAmsWXqkFAwAAAAAACgkQkx40uCg/nzXL
UgwAjb9ysCT4ESghsnzKQCbJn8QFrK58H6obFBO3Hyu2oA8+le1RnojRfHL/46kCTQOv3y0xyhrk
dlhy1A847wVlEbcsakH/Tn0zVP6ZKlCGDZk9v2rw6AUiD45sJIFrIrOm00oL3JWs3FFQ5Qj/0nEg
WOz5ldw4bcp31nkv9EB0zGp6cYRUtS4LP2/3BVHQhoY2Ho84/HF2v3YocwapxVHCPa79ET1eTtlC
l+F2sJRQgrsfvGkwZpweZRwg//ixHLxkVmn4nUbv3ZE5LlVyYtk/y4zlB82twp11b7rvCJ7DHZUy
NPKNumVjdPRCaajqk8pPKXE0rYcLjEzgPWJvkltpnChZlZaxkEwN2kC93vIq4xrH2ZMfZP7aqPue
bJ+HJaUsSaSfCaJes9dW4NKbINaGwumAE7vZ1qWhOmOF3Tmeq90yIoaMXu/s0SlcqSi5ATzogu5Y
wfyp0OSgILkZpGQ/etxTxoM/Ua9Lr1jiSAu4xvuMEWD7Et70kjxZ9nU8zAO9
=XH3w
-----END PGP SIGNATURE-----

--------------cV4O21Qn4KdaEvyTCe0jE9Dw--
