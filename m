Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611834;
	b=eG13zO38/GEf/1Bm79wQFwyN7gSaI5tPcCy91Z40EGMQg4X3HJOTh1DYx5wPmB4O2oyP
	 ggD49ov+LNQ6eB95w9DnkaQyFDWfsQGvdN22ZgHOtj1GdjFtrFWvXBr6dWteEW0UrMChS
	 6DgA8rpOZNWwNF6UTgFuruS1avQxtaoYprd4BigX8z3kdEIukh5qAAw3NjcFJy1mlEIKL
	 Oq5PqmUiIUM7eVFv8rkerd+P/8B3f0qDw1XtirY7tETK7Bnwv4kWHaq8OsZrRo3RHIx2A
	 B4or3tT1ptXfSTQ/vnSQ/cRTTF9wddFle9vX+8SJNgAcR1GMHN2b8u7prU9cssWepaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611834;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NL58EAgyIT6wWZ3YdtHSEJBccw9moXZIQVNVlYMB320=;
	b=hPwNto0cmra8e/yznJGh+nDJZkB5pfc54npu2eqoD7YAXMvz15BDosPvb+pXVCcQGzZB
	 dCGx2g3XelbFlNAYsJS1P+IUSbMvjlMc92RFkJ67KobuQ5fSlEuMxVR4sgGXE748mlpmX
	 WiqgN3U+vYfqi+bVjYdYXSHJCB1N6aK1voRXeWSruUpDCoZTWxZ5hkXnPA9I2Ce6FkSpk
	 E5HVgm0KSl/63w/q5gSVV8EFtuAN64d8dJVA9A/wJg8wl3jtmmJzC6b/DpFIM42+JJzwr
	 Dz+G98pxYFGzM5cAz+gXNDOAvvr0xKp75aTAoBTBIyfFJJhVIQvMCto6UXqZPk0a1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=kYqJWjdf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lbjnXfEp;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C664606A321
	for <patches@lists.linux.dev>; Mon,  7 Dec 2026 02:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C664606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=kYqJWjdf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lbjnXfEp
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 259727A029B
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 21:50:33 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Sun, 06 Dec 2026 21:50:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796611832;
	 x=1796698232; bh=NL58EAgyIT6wWZ3YdtHSEJBccw9moXZIQVNVlYMB320=; b=
	kYqJWjdfBwpMVdhbZoEUuolg+GSBQNXsSmCSHEqsPu9reiLVO9aGEr7hXQP2Ktbs
	zE6vH7N6ZkGbG0sjB5ik3pkHseB/ARaU7bxP+T6qFFewxw1KW1/CeZxl7NaVs7PG
	TfmpwhE0WUKfkFToUIAnXkzpIsAuwv5henNVOagyKiIg2fiXFWBMiRXJHCZfNf9d
	hoBt42T8jkg6GhbVUIS61mj8vicMfAQeg5FLM/1AFkYm7yD/iE0b0obPj6zMfsCb
	ds+2dBllPnim89XoUxiiNALQwgZCeK+nkvhCyHazkHCUJmIF5mBnTXmlBLWcTFuW
	tPiGhjc/ddESgNmuB+5RjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796611832; x=
	1796698232; bh=NL58EAgyIT6wWZ3YdtHSEJBccw9moXZIQVNVlYMB320=; b=l
	bjnXfEpP7ZpVgKq/uzGCq10OnJRGWWibIwz9k4RFGPD9QnymtujflhFU5I5jyOV2
	UJt1pnrLwpnp64rhwLjruQw3jXebrFH7ZRAoNGCcgFLhKgL8WEzli1pi4sdLKXDn
	SYzyH+q/OAIW4NNKIncjadcUKdFO61ZDF4zTy9MSgo0M+FOsFhHVIVI+1Xr1wSL2
	0EW9yr7+FUFXSrR733/vGoab62LsjO3nDGLZzOVRKRmvlfuNTzU/SHTJvLiwmWEy
	1Z3usnhOykpjWScrGlPN7Df6pRdli+ep2y8agtr/FRmE70/3BN35PYnqdwsKnJM/
	KPDydTE2r/3IvSkUs3kUQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796611832; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:rqwzwax89bdesAO3Sw/+VaD+h+XSMzfrrKg1Fb3jwBAeFOX
	oVOuMIroO0TZrDfzvXnMFQgxloAfg2Qt8a8Nts1yaBNtziAOKiSOxv1jAw0kGzeN
	uTrCqWcDPbyGzBIMXWH3zEK0vGzbF7ejZ3c4RXdOJOCM9eg9e0U8P96pgzark/Ws
	b5nctS6f1T1n8lAVY6gd65ZMuZi3qrc89KthbvC/75qlzxvRJhX/BhsHl7Ozpk87
	S9+a4LQE9TKTVUtI03AFlVYhQGy3VgS/PzOaW/HKYIZ6zgeygu6Q/XenD0G3TZOY
	j0Objs9DkPr9FXsWErqXKEvJWOVXvQKwUBb/Few==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:8m21ZVjkTivKgEJHIPQtdQXkDAQzHlwGLX5hRCQwHIs=:+IyneYqFnsPiFskK1SDCZ76MpKioqxgOLPWoYMBNuWo=;
X-ME-Sender: <xms:-B4Wa15zXD_zjru1Jmws15yMWZbTI_rkbgMy9UsSt20gAxiawk1R1Q>
    <xme:-B4Wa1-UIBnyFbo4ig3T3jxGt7q5LJwqdX4KrmAXfL-ZCQUBSFwApIYj3H8VWwptp
    SoiosVKDkze2U1TM_vdyetjad_q7H3OnBY9fVzHSRqgqiWN4xR1meQ4>
X-ME-Received: <xmr:-B4Wa3Fe3n1pgXm7Odq7_vHS7mqG29wScwkeeriksRnRUiH6VHj0jp4S6qtEMRMr-AM39p6q5wayKzNwF6Xqt07i16Qtf92g>
X-ME-Proxy-Cause: dmFkZTFVkQ3BTAK2RzogRSh1cij7v2wob+AfMCMZX2H7Y/BrKJ1n/N8ksrxrw885rYh90R
    rzsqRYBjmAVDblO44W0d/567qNkevv9ZqGNr2Dtk1OAU2QNJcWzxUIpxUiP+9M/5k+5lnX
    w6CYNzgxKL8+yfw90Ieb51QIQuZyugO6LpvgrX3AL+ra5Df/PhOQg9+U6rGHnTqH2PmYkg
    OXw92AAY5P6EOfLPri8qgFCBIY/8A2PupQvrgqebUO0X5MbjUocUll4BxEsiMz9xSOZBOt
    fFammey8fIv6s5jslpnSIynaoBx+hqwAi2Bo4J9oDhctKELeOmHXSBnV031+tqX6nQNerQ
    NQVzX9pk3pFCnmIlcCcICTXA6YzJDl58v9+XklhRG90Mm7i8wqaAkuR8LUCM/YrKC0aGnn
    keEHQ6Q/nwVDPfA/BZXhbiRLrz240jqsrLO2/G18HeJeNCpHi2qoRulCuC+GWpQRrW9nmZ
    6lK7mFE22Wjszte7d5lJG/28mRhP4L+5EnKe1xtUwTWevasooLzKJP9Sb6x8FIN9raWDAE
    ZJNPk541udMj4hTCPyrd4CDo/FSuHzDOMXF0WBSzkT3a08dtRTp0wdWUNxh3iTbnVww0rl
    Vse3GRt18T62eoCqFuzD9iUXaOMccnDc/7wBUrzSio0oMWvTowcX9cGM5lKA
X-ME-Proxy: <xmx:-B4Wa6Uztkfnerz2MV166QR7Xo7xRbWE9mz6fVruuf_SBEthxrjtxw>
    <xmx:-B4Waz-k1oCf1oUm4f25h44f_IB8MREIjQMzFbxAQhhJElcuShaauA>
    <xmx:-B4Wa36ZeoELp3n1G9oA04RrcAwuMpuT39ueu950I1Il9IfW1pd7_g>
    <xmx:-B4Wa8lQvZTwfvKkfVVrw3OTgNDRir1DEboDGQXTjnNp9ISuUjOASQ>
    <xmx:-B4WawIIeAUL2EYQuLFgOo_SCRk-xxR8SyB-KPCc9R_Sisno8ij7x1Pl>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 21:50:30 -0500 (EST)
Message-ID: <09aed2a3-bf4e-43b0-822b-f0dffaa86207@pobox.com>
Date: Sun, 6 Dec 2026 18:50:29 -0800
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
Subject: Re: [PATCH 7.3 338/742] drm/i915/cdclk: Ignore SWF18 in SKL CDCLK
 sanitization
To: Sasha Levin <sashal@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?=
 <ville.syrjala@linux.intel.com>, Mika Kahola <mika.kahola@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 regressions@lists.linux.dev, hrprv@freenet.de
References: <1909629e-0e1e-4642-93b1-1996459f7616@pobox.com>
 <2026-12-06-1-daily-reply-0018@kernel.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <2026-12-06-1-daily-reply-0018@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 1:24 PM, Sasha Levin wrote:
>> git bisect says:
>> # first bad commit: [39fdc94eced6f42fd25c21e7344012262dc743c2] drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization
>>
>> When I revert this patch on 7.3.8, the splat no longer happens.
> 
> Ville posted a fix for this, "drm/i915/cdclk: Ignore the DPLL0 override
> bit on SKL/derivatives":
> 
> https://lore.kernel.org/all/20261204231720.922-1-ville.syrjala@linux.intel.com/
> 
> It isn't in mainline yet. Could you try it on top of 7.3.8 and see if
> it fixes the splat on S3 resume? I'd rather take that fix for 7.3 once
> it lands than revert this one.

I just tested "drm/i915/cdclk: Ignore the DPLL0 override bit on
SKL/derivatives" on top of 7.3.8 and it successfully fixes the
splat for me.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
