Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806474;
	b=E3H0iVtcQTXIlf6HZvpN52Lz80vYHI9Z0J1CRyW5ZLk1H97TYbh/EMvEnfTuhr5SGmz5
	 YA+QuVM/+A5EaFuEw/45TG0emAMt7JZZm493Xq7v0xf+twXL9YTIpAYQWQoxMHubUR4BT
	 B0cMZ1kpKYrg7EM0Azsc/Ftdd+tYIiBxDkX3fbI8rq/cMaSRYFWUMaqjFOPFnOiGGYPeN
	 ufzE3cQpSDuMRYHp0/29upv+EO82tbT8k8xraIvHsAWu2fDVXH60GlQNrjjyeKp9MCx+2
	 Qhv8HbdwD4EJaOchWiWJva7Wnbxk6KLTdv92RsMPVUGaYh6ry8n36otatQgZAlAEiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806474;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Subject:In-Reply-To:References;
	bh=1PM8Ehl67FyYRxEJGwre7k9dAZSs1+xUnMqU//dw1s0=;
	b=Xl/GEe/UUVR8B6JhFUxyfJbZoqgyHxzK1Opg62BOzlFDAOp4h26sVPTRD8TVGg76TeSC
	 l/02YBjd6enFWnOsbZf3k3ai+zH82+hDL4Lv87mHMF7lfaT9UuX/uLzNuexk4kjt71xAg
	 ltQpOjSN9bjyvskIJiJsFBsUWCwaSIm5Bzm61TcsfCEzAjTPdXa1U+GgmjU5u0z5TH+No
	 kzHATrjVkgAyunhjvYEuANx8QGLyLf3+BZZIM1PrWsusuugDZ2ILBU7ZD6KDfwj9ddcW7
	 JGQSeBJFqedqH8oJXaN+CnOy2dmezzwabk8ao26KT/yavMyxYL/MDbPscZC98Q5q4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=martontoth.dev;
	spf=pass smtp.mailfrom=martontoth.dev;
	dkim=pass header.d=martontoth.dev header.i=@martontoth.dev header.a=rsa-sha256 header.s=fm3 header.b=Jr2FLjkx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LX2ETQbq;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34100606A330
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 08:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34100606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=martontoth.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=martontoth.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=martontoth.dev header.i=@martontoth.dev header.a=rsa-sha256 header.s=fm3 header.b=Jr2FLjkx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LX2ETQbq
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 3A9B7EC02FB
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 03:54:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Wed, 09 Dec 2026 03:54:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=martontoth.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796806473; x=1796892873; bh=1PM8Ehl67FyYRxEJGwre7k9dAZSs1+xU
	nMqU//dw1s0=; b=Jr2FLjkx2rgXdhH/hElz28yfT/wDCDrow8C7rgawWfa/dyqH
	lmOeWsw82Q/g2sbgLtokGkmTuEkama2B/CNxAkOblRcg5ms8I2BWrLU4WCVzqkeY
	/WGls5U60RjQG6PBS2mBd8YLnJ8UApbQe8RGYcT4kMcRgieoElBnas32wi8wCNYn
	XhKwPnD5anOJ7nNiPN9pEpGETya3d6Ty+/4XND0RAyINAMIvsTUM/Wk7l3TBsUjS
	ox26MU8wEgZNtFexLhVTVl40Wqeeiz0XEoJ/Z3H4DbIgVpg71EKrHsF2RzSUMUsy
	HDgZGaceM+TrV5qs9n5MuhxfvJKfUpysUDHi7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796806473; x=
	1796892873; bh=1PM8Ehl67FyYRxEJGwre7k9dAZSs1+xUnMqU//dw1s0=; b=L
	X2ETQbqzCXUm1eunjqWaKO4/3mT4KOpvXudYVLJyGJeSB+hR+JNY0AOPzx6wEKW7
	VefRtYkDZhlXXgrnVU5KdMPOmHAUG11c2p2qoiVoUGH6x9kSMeVnxB7Og9KXbegj
	lMAPBgRoZX4JakCA2gUJMkE/RxpFFx82xJvS/U0paWE9fQQgnYaqxWYYHf/QtZKK
	cv6RsUcGFHCebl6JeaQydMpVJ0XGp85NCSatoYHzpY5WJ/VX5QWUCyQngIkD3sv1
	heM8vlCw1BBTEvFXIEC6+ohdI/NcPU1j4IlOUh4MjgYFjeg0RESk6Ds1zsEy10M8
	CG70I9EHk3DybFCNTk7Nw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=martontoth.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796806473; d=martontoth.dev;
	mf=PG1hcnRvbkBtYXJ0b250b3RoLmRldj4=;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:Q6g04jJ5XcDvSBhVqkYa4o4vA8XUU/CP6NRp2mYfjxyInJg
	Lb80l2o70bnkci1iHIpYoFCmC1i0ktDCyM8kMQrn88uwVTve0VZ6SK5qRwS4onWL
	X+/XSMcYprBeFZKQEuKZMJ4p/TL1H42A2dzlQMDjaaHdvSGkRu7E4t5Dk2AsatRs
	sjEbsG1EGc5Zqm/aoj6a59DB8b2j8UXO9XaNlzDVkItg43UYqnrEfXkmiL4XtPlO
	lfFtUhAVPX3vKSWhn8JtRETgWvM3KCGjebb7XlgJ9ytS1ny5Zt7I1oWEWF1t3gRt
	NtlbZgQXIyNbgTvjcpGiKjd58ByUHE8qxea18Cg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oGh4JJLyG6CDfnWrsH8SZF+8/FmVRDd59UTYOQEEPv0=:l8/vfiGtzdH/C7CoHCeSTbXd4Ztl+fOtC2iTjw3j5l0=;
X-ME-Sender: <xms:SBcZa23xUpuJQwcnnM7yIJnI9-ioTTApb7eR1hEZYBEosXHEdudaTw>
    <xme:SBcZa3U_LSA-aXGqFye4Fx57Q59x9yGTPXup3YKektOGBstfesDVrnXKmnFOHcyle
    pLZvI5U6e-ef5eQUlfZvd8j8dPodHhne_tSxwVJ2GHK8WE3oYDR0BEY>
X-ME-Received: <xmr:SBcZa4NmcUeYaYbhtNxvB_kqGjaUS1xRURCRsdo027MfbOdoel4m5wyGgVe0QrcY0w1lvOzufzh9_1Hj_9E4LE15AzHFsCCMzg>
X-ME-Proxy-Cause: dmFkZTGqW5Zp2Jbh9UHrtNoffPHq9RSVkI6YQYTHCtDN63qMKJ/GH5XUYzmAOhAyZVEOF4
    mICI0for9ra+/82zjsgckOJw8nJWVxEAkNQhT5G04zOcO8wsEnSOvvrhhtfeuGE40rlBFb
    9ZNZyYm+LzmNJFjdMrFEdqKglNzMx8eDctHNz7x2OnGFwLUHnV1d13u+rxC6+hOjpq4R0a
    wfPlyQ0hNRX8E9D+n7WfVCiYmrd5EnVBhLqmhLboRPPGVScFzaQV3P4wWt+8htLzTP+dAm
    0qZpg9F7ocIKSRivGxj6dmKbW0txsP3oZ63pUArsJn7/EiZpmgu+9VD1S3253iSXml+Eqx
    D2JF1X+zetPvjGT4x6dyVfAG7/EuyMiFIIWPAECF5r94y4r5jE7o4ZhMNbS97Riz4rueuE
    bgoa0+6poaij7/7BzkFZ2u6/4w0kLtbv8BgJZKe3o5kzWNwnf7Crfimy7XwdROEkO1edpc
    YjqRhKfBpqdEuqgyrIVeMC/5hQXXs0Ks4GSLy2k32BgfP27f4DrK5Kx9Frf1iLLBT1wlRp
    IvWKvilofdpXmS8bE0eAiLT9nA7kWUra4df2EIM4TxlTG9yjwH3IRRx6x6RD3ReZPe0vy3
    jc7Qz81zp9GEq4aiNAWtbgHDk3l+b4hUbsYQKVbmJ3YVs4jYCfYDZCXGePGA
X-ME-Proxy: <xmx:SBcZa60qC18DMIQFGMXkDT7TjAmS7d__DdPVhVNVjYBH7M8Zj52W3A>
    <xmx:SBcZa8S0X61Ca4XpjQwppzfvppyGAuC3_0ImqM_zlGcG2ztulpF1aw>
    <xmx:SBcZa1l6CSgOus-E2z_IgiDvLjPtUH0xkSBYYQFC0twOoWsdKGT78A>
    <xmx:SBcZa1NHUlAejdhJc-bDW6b70kyG9C-R9iOulQrAs2K2PBcP69GsPg>
    <xmx:SRcZa7Cj5AyPdleSbIVq1tRFWMihlEZiO04I5-LitqpyvP8hjR1LV2g->
Feedback-ID: i07814980:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 03:54:30 -0500 (EST)
From: Marton Toth <marton@martontoth.dev>
Date: Wed, 09 Dec 2026 09:54:26 +0100
Message-ID: <1796806466.fc93883136dc@martontoth.dev>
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
Content-Transfer-Encoding: 8bit
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
    Greg KH <gregkh@linuxfoundation.org>,
    luiz.von.dentz@intel.com, sashal@kernel.org,
    stable@vger.kernel.org, patches@lists.linux.dev,
    linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev,
    Thorsten Leemhuis <regressions@leemhuis.info>
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path
In-Reply-To: <b7a2e639-de3a-4023-8a1d-30f3799a7424@oss.qualcomm.com>
References: <20261125143828.554045091@linuxfoundation.org> <axFfOf7RbS51mN8S@x1.ze-it.at> <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com> <1796755965.e9e408db17dc@martontoth.dev> <b7a2e639-de3a-4023-8a1d-30f3799a7424@oss.qualcomm.com>

On 12/9/2026 10:10 AM, Zijun Hu wrote:
> This looks like a controller firmware bug
[...]
> I don't think we should revert the change since it follows the spec.
> Bluetooth v4.1 introduced this command and states: "For HCI host
> transport the Host shall set them to 0."

Hi Zijun,

Agreed, the firmware is not spec compliant. But HFP worked on these
controllers before 3efdadae3a25 and does not work after it, on at least
two Intel parts (8087:0aa7 here, 8087:0a2b for Thomas). Under the
kernel's regression rules that makes it a regression, whatever the
spec says:

  https://docs.kernel.org/admin-guide/reporting-regressions.html

  "It's a regression if some application or practical use case
  running fine with one Linux kernel works worse or not at all with a
  newer version. [...] The "no regressions" rule forbids this to take
  place; if it happens by accident, developers that caused it are
  expected to quickly fix the issue."

Handling-regressions also covers regressions caused by bug fixes:

  https://docs.kernel.org/process/handling-regressions.html#on-regressions-caused-by-bugfixes

> We already have HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN, which falls
> back to HCI_Setup_Synchronous_Connection. may try it.

A quirk for the affected Intel controllers would be a fine fix, and I
am happy to test one. But users can't "try it": btintel does not set
this quirk for any controller and there is no module parameter for it,
so it takes a kernel patch. Until that patch exists, every stable and
LTS kernel that picked up this commit (7.3.7+, 6.18.66+, 6.12.120+)
has no HFP on these machines. I am back on 7.3.6 for
now.

So, either:

  1. a patch setting the quirk (or retrying with the old values on
     0x12) for the affected Intel controllers, which I will test on
     8087:0aa7, or
  2. a revert of 3efdadae3a25 in mainline and stable until (1) exists.

Luiz, as the Intel side: do you know which Intel firmware is
affected, so a quirk can target it?

Links for context, as requested:
  Thomas's report:  https://lore.kernel.org/all/axFfOf7RbS51mN8S@x1.ze-it.at/
  Thomas's btmon:   https://lore.kernel.org/all/axX5pp14eB-ackyi@x1.ze-it.at/
  My btmon:         https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/

#regzbot title: Bluetooth: HFP/SCO broken on Intel controllers since Transport_Unit_Size change

Thanks,
Marton

