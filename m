Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326454;
	b=AsS4xhTwTIr3Y8Qu9GLw03/YlIElH15/BbMahj7+y3orYKni43JCVDapI592i5rMIPql
	 h82I5MyVCcALD/KdsfMA3KDwsduD3ARZHE4e75VdoU/MLwQ2mz53B7iGvJBvm+4jvTtQI
	 K+pK5Vy4SNwokl+MDCgfuKAqEcte7yQEqrXpG89TrjUr/DrkWfkSlIHKtq6Ka1v87eLGa
	 du2gZ373oFGU4PJ65sXtvAAZ6izNot03U76YIfOpbVp23l5+O3sxq+TwgvR9PGa5/eIH4
	 zF0k0zoTK1IED/ImFlx96khMIM5LjipvKCNgePPRCOqBCTH3Bo9apo3FmQrDWahX3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326454;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BWuIbSQBzHky2GQFIxHlTylOTAu7H/kbr8BmK5QqPtU=;
	b=J/l5isgsSCgoCADJ22Tq2Rho5om7rEUJROntM1+OIyARTrtUpssbQD3VRVfylBRym3hL
	 FqnmdFfnEfGxowFphJwP0G0Ysgmv15cdj00HxJdFkanW/Hllf8cYUZmp29LhW+CFF3Abm
	 uOZi5SAia9nbVWuIk66MhR7qinsZgHzHlL1Et6pYj8J4o1g/PgB3KrF0oWzn/VPGNK7pN
	 G5CmEZNGgH39boKV4oTA+9fMfu8IWp2QGHK1tPc+udq9kbJ5YWSc8AjP0iJ2OB1GaCuBX
	 dkTi3eEIOphvWJQjNPw0MsMRhlbfTPl8HZj49fgDkoKHPKfebblWHn81sCzwRs6kw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=mcvksiSb;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E08606A326;
	Tue, 15 Dec 2026 09:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E08606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=mcvksiSb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797326451; x=1797585651;
	bh=BWuIbSQBzHky2GQFIxHlTylOTAu7H/kbr8BmK5QqPtU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mcvksiSbJ9zU3uq7meU0VmIMwDXLR8i5NXBJntr2yviLq5qGuiX6Bmi/SOY/bP0GQ
	 brvI6LCLl7U6OtXF0pJg9wf9Nvd2r6Uf6KVOVbI97f2G83xOkSRf5XJ+45imPo+DoV
	 hgZM3Whqupg7E/B2bcUI2RhLKUfmJMjDZH3HfeO4oTBhJ7IhA/s5y6kzv8IzpRQN+F
	 NgfjQbXvhotXoulFR5m76FA9224O0kJbREQfxYAgF29+1Lo7OozHGQPoZuD3ZhKnEi
	 x8QvPdNDwV7eF54YLD7fVQP1E1aUPfsTWatLJZVmsALLRMcw/jLPiEcX6nirEUS2s/
	 zXDN5sFN5JPRw==
Date: Tue, 15 Dec 2026 09:20:47 +0000
To: "marton@martontoth.dev" <marton@martontoth.dev>
From: mobrodykares <mobrodykares@protonmail.com>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, "luiz.von.dentz@intel.com" <luiz.von.dentz@intel.com>, "patches@lists.linux.dev" <patches@lists.linux.dev>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, "sashal@kernel.org" <sashal@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, "thomas.zeitlhofer+lkml@ze-it.at" <thomas.zeitlhofer+lkml@ze-it.at>, "zijun.hu@oss.qualcomm.com" <zijun.hu@oss.qualcomm.com>
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path
Message-ID: <OjoBytfrecrMubsFXfp6DmQH7eaj0PZ9Bb9dNQQTFt1MvCzPw0EcnuPqIMrMAO7_gQgEhDB4nHF3Kkat5OBDRyiZzvm_spSAL6cN5D1zjNQ=@protonmail.com>
Feedback-ID: 43179369:user:proton
X-Pm-Message-ID: f504e5285f88c0e853446130dc9405b00146ba02
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

In reply to:
https://lore.kernel.org/stable/1796755965.e9e408db17dc@martontoth.dev/

Hi,

Adding another affected Intel controller to this regression.

Hardware: Intel Wireless-AC 3168 Bluetooth (USB 8087:0aa7)
          "Legacy ROM 2.x revision 5.0 build 25 week 20 2015"
Headsets: Sony WH-1000XM6 (HFP fails); Sony WH-1000XM5 works on the good ke=
rnel
Distro:   CachyOS (Arch-based)

Good: 7.3.6, 6.18.65
Bad:  7.3.7, 7.3.8, 6.18.66, 6.18.67

Bisected with btrfs snapshots to the update that moved 7.3.6 -> 7.3.7 and 6=
.18.65 -> 6.18.66; the only relevant hci_conn.c change between those is "Bl=
uetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path".

btmon shows the controller rejecting Enhanced Setup Synchronous
Connection (CVSD, HCI data path). The 59-byte commands are identical except=
 for the transport unit size fields:

  good: ... 02 02 00 00 00 00 10 10 0a 00 80 03 01
  bad:  ... 02 02 00 00 00 00 00 00 0a 00 80 03 01

  7.3.8:
  < HCI Command: Enhanced Setup Synchronous Connection (0x01|0x003d) plen 5=
9
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
        Status: Invalid HCI Command Parameters (0x12)

  7.3.6:
        Status: Success (0x00)
  > HCI Event: Synchronous Connect Complete (0x2c)
        Link type: eSCO (0x02)  Air mode: CVSD (0x02)
  (followed by normal SCO RX/TX traffic)

Userspace sees this as PipeWire "Failure in Bluetooth audio transport" and =
falls back to A2DP; the headset mic never works.

Happy to test the v2 btusb fix (20261213-fix_hfp-v2-2-2c796cdbe391@oss.qual=
comm.com) on this hardware and report back, and can provide full btmon capt=
ures if useful.

Thanks,

John
