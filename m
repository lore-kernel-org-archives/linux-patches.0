Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883757;
	b=xsGGLGpNWF4bvKfoSiOceKmPhEn66uckIgl2eWU9CZi0nazsDyuO0KLlPOm+yww1qDz2
	 qXY6ZljpDdrc6DPKugyBXLoCz6+yK/MuFSYZrUFZU1QVsaAchSthje9CSKWjvaLGLxeQN
	 43gWWP01rrzn2v3hYi53FA6KwKjyyWC6zZcd9pYUcUnTlQ6NIla/E2kGxlaw1bs3k6hxh
	 fmVMJ5BvZIgQz9FLC01n9RgMPDowqdZ6AcnNK1SKM8fxIFxYL+XBbB0bktVa/KzPELPQO
	 xCVmcb2zVGixlW3w+9LJFoUjDBX1i9DKBxPQ3ApopJpDFZcIwnV3P7Jo3oYrPc9bxVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883757;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	b=EbimhN2ivPb83Ak9T/PD76XiZAjobntGTJ7EDUOqeFkh56yAxYEve3eP/V6wlwKWcBDD
	 cjOXBqJCdC/HAEWD4uD82x3bc2rfPiyxldURBYW/hP/GMs66D755p3eU1kW4iqnX7AJ/+
	 oxfeluRSS/diGpKuRjvrq6x/f6PqNITghmAjUijjQ8zRkLFiaHnHBoZBQ39PlMbjO0Yew
	 iRZ54c18Ks40vA3SqaTcN7+l8sYbyv6UGpMmFwxl7pOjlKhEzc9eGKiOKBAPs9Ft03TSy
	 YF0FA5nQ235LKPAYzhUAsI1emcLSkUMBbu/6oN4GnYIVt81NWN/vA2OFmL5DQ7G5f1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=o5+oNAv8;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5572F606A31A
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 20:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5572F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=o5+oNAv8
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id C2D33FCD84;
	Mon, 21 Dec 2026 20:09:04 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XuEVh8RWQ9hT; Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B8622FCD83
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797883742;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o5+oNAv89h6PsxvgPb6CcfrS0Qdb9j1Qq6VwU5e0eCyLZzVDJSpwVbOks+sVCJkjk
	 +ltlJjs2sYPObFE9SJY4+cPVBR6ur147eRpOSb9b3Iwqbhu/9PCIPEs0qtUOeyTtxH
	 QyjH2ahQP+PFZgPEOmVIrXAAfqRfOgOtkmkOmO+SvfcE6jZa4b3hMhGNSO89bM9G/T
	 7tzXEMps4Ig+hllYFoWV2Vm6MB0EIB3MPQIV6jtOC0NX0yGHDs8Cdy2F0OBVht3Jj3
	 aWW/KKXFtkgfs68Ir9A5KxhTDscWGtDdfwx9bBi3SkpUZ5AwIE3xmm0POBY4GwZVgr
	 xgK2lfUycf02A==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Denis Yakovlev <mfthesun@vivaldi.net>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable bass speakers on HONOR MagicBook Pro 16 2024
Date: Mon, 21 Dec 2026 23:08:57 +0300
Message-ID: <20261221200857.70700-1-mfthesun@vivaldi.net>
In-Reply-To: <20261221171316.1184659-701-sashal@kernel.org>
References: <20261221171316.1184659-701-sashal@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list

Hi Sasha,

Please take 5cc1749b5f154 ("ALSA: hda/realtek: Drop unneeded DAC override for HONOR MagicBook Pro 16 2024") together with this backport. It drops the unneeded DAC override and corrects the speaker descriptions in the original commit.

af53cdc10cdea is optional and only needed for headset microphone support.

Thanks,
Denis
