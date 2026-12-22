Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976715;
	b=plMGURcNicEf0Ednlp+M9b04/wUde3X8r/xLt188vyYzGUQh56faiaQV6975gFR9CvTk
	 M7uBJ5SKuSZpWOWGLl+3f+fQA5EKfSrYMLv2yziNOck67V03CJxBgOX/VqlI0o/VqVlBv
	 Uan2uCem9JnWrYEbIOdyhRL2GXD6n3ssezHcpPbhEce+LMqyPpNFOIRGPzlF5TYZcwzue
	 K0arh4CKqVJigst0Q2Xwz+MyMKRNWf+ICBJz3Vn1eNgub7G3Q2q2mD6UuFG2iRUX3wQti
	 iQvIAFCIXFkDogEeYY8Vc29Fd2P6BoGRl583dwKZG2eol5K5831knwJLj1X4nbzac6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976715;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=h5xbcg7t0k3zW3dqfcpucrzMXxXRFunhN4+gZ8QnjuA=;
	b=btiiYsGedhU9uOQN3iQv6Ot+CxQk0jBQKZUZ/vGoK6YH0PZj8jgNHyUl5WS1hbwyY3eI
	 8/S5Ds3W3asUHEwjkip5liV/0zvxwyi3p14HGUtV0DldXNu2UU4xfbQg2mURjDzPLoVzb
	 4eZqmZOSMOH7dqpmkcfVLUPU+cyf4f2kdgAHKiqKdVTo05dP7BdRd27Ax8EzY+Z6BhNkI
	 6pLpTXDX1TIYcEIMDQM+S7bwfB7ET/UAm8agd237W4/DajpDTFeu7URFziO5FCCCJE7UA
	 OyfiTHNxfLxauOj+WabdONTMUq3+RtopCCeq2us0+5rLj8NHrHQ2Kjn2VUkW0MBMpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qRHAYJsN;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77787606A333
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 21:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77787606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qRHAYJsN
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id g4RSxWRHryb4Yg7sRxqhiC; Tue, 22 Dec 2026 21:58:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g7sQx7jTvxnYNg7sQxLPuI; Tue, 22 Dec 2026 21:58:35 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b2af28b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=_jlGtV7tAAAA:8 a=FlgjHuZR7zT5IdP5zA0A:9
 a=CjuIK1q_8ugA:10 a=-FEs8UIgK8oA:10 a=FO4_E8m0qiDe52t0p3_H:22
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=h5xbcg7t0k3zW3dqfcpucrzMXxXRFunhN4+gZ8QnjuA=; b=qRHAYJsNEWxMMFBUReQb2SPetn
	2p/4aypzPdMcGQuQN+wd1fGAQY7hFTaTOJwyLl8deUtj+OrDWEtQyzxKVABjWucffFRA+kv0eSdr5
	MerJIqqiFqwWsZTfCz2wzAS/NlTUzTrsZriNTWJp3/vdXPuXLRvxPTdBoo6WE5dOCtvpT6uOGfPNX
	h3tsaFfJkfBZXM7i2w8t834OPcFTmLlUFBCHigUllduPSHDnMyFPd3cEay6xj0LnY8DdA2s2Z39Em
	XSuFRYHtsDaQ+vRZcCmOlsoHnQgcnY1uyX1y1OMGZDRWyk3T701Y//RXh2gAz04YovN6MrMRx7j9D
	SAdrlxdQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39560 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg7sQ-00000000QQK-1Fi5;
	Wed, 23 Dec 2026 03:28:34 +0530
Date: Tue, 22 Dec 2026 13:58:33 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
	Qian Xiao <heyheyco@gmail.com>, jdelvare@suse.com, corbet@lwn.net,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] hwmon: (asus_wmi_sensors) Reword BIOS
 upgrade advice
Message-ID: <a2571f4f-bdf8-4b08-b3a5-32084837f01a@roeck-us.net>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-680-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221171316.1184659-680-sashal@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg7sQ-00000000QQK-1Fi5
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39560
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 38
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAk9jZ7wyQ4qZ7YU8LuRrkGFIvVcaVSJQZdXXF9LV4YMEhiNsYSiC0hUcXCUsEgZIWx1Q2fFT7wc4dRuS+HAkiWHKR2l8QmuxM5Noml/m1ahbzkB4NK2
 j6TCeqMh2vPsB/cogHnEw6zv06apOjRGtPn9qy8h8sBICR3+uEyPOP0Low7VwsP1xtdgx+OUS9eaDOpplqlK5NgMCfYPHnTky8yCjKK64P9HH21QIq1HxStG

On Mon, Dec 21, 2026 at 11:59:55AM -0500, Sasha Levin wrote:
> From: Qian Xiao <heyheyco@gmail.com>
> 
> [ Upstream commit 58d7d43e48044642d22c4c7afc4c5b99103dd684 ]
> 
> The Known Issues section suggests that upgrading to a BIOS with WMI
> method version two or greater should rectify the problem. However, the
> driver refuses to bind when the BIOS reports a version below two, so
> every system using the driver already meets that condition and the
> advice does not help.
> 
> Instead, suggest that upgrading to a more recent BIOS version might
> help. While at it, fix a typo in the preceding sentence.
> 
> Link: https://lore.kernel.org/linux-hwmon/CAFGXJCm6ZWK0NsFhZ1_ycgYtTTT3nhqj9mose60t+Rrry1aPvw@mail.gmail.com/
> Suggested-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Qian Xiao <heyheyco@gmail.com>
> Link: https://patch.msgid.link/20261016163509.249020-1-heyheyco@gmail.com
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

I had previously asked for hwmon and watchdog subsystem patches to _not_
be auto-selected for backports. Is there some formal way to request that ?

Besides, I really don't see to point of backporting documentation changes.

Guenter
