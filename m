Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219379;
	b=WaS/uvzW3u02G/ewm+y5/Ui4C/yCTh+R+0AJIy6A+S3a+xh/WasuBKqqojPyCoLwnaEI
	 510Rf8bwNDARm/wtN/cCpeJX3qqVLvCR4gTvLdMWUlJ7ZhEuAWXX3Qk8GMswFKrR82HMl
	 QxRt88gSWk9VDb8pkGwIMG2D1oIF6PKrXp1LeJC2uaC1k0+iGJcYM2978uUV3WpDFvvLw
	 YsulUG10vX44WM5TIix/reyDNuLfdAHy1jiUqa51O5Ra8xrFMgNA4vcPsgj9IE94W8+c0
	 YW3OLff+BMtfKrS1oNbr85AgCYNuCMYKqxuHDnWikHCwmO+8UrAw+WD5B69CyHe+9aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f4D77PEEk3y3gqHZTyW+WRM+vuF5+wY42iPuzlnwkT0=;
	b=3Q1KbuuyU7c2R8ipqqccbEmiFlZOJnP1KiC+EKRVbneQW6ihWyDIuwoj0IPqO2hZe0dT
	 FRbbTOCvPA5yMyOswSuvVmra/ICBWMghmfZT2VUb0l8iOHcTACJksI+JS16h4l6oXaKhD
	 7ci3rNF7yaSxbVdBRSk2dkwOekv2utoV+s7yDcz8yKk7teeXkyuZvGjJET+djj4gI+R2L
	 cHEws/QPRw29kWDWlsJxDK0ONpAqPWbZcUglLxf92U1IOY7qBEwo9itVA1VFGVkinMnXV
	 bU4CXq4MzVXSOsfWqwODaotq7PcWdVEqtN+I3fF+2XdNmzwBZuNJPryBJu2hO29RwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gys2U4Yl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1866E606A693;
	Wed,  2 Dec 2026 13:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gys2U4Yl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFA21F000C1;
	Wed,  2 Dec 2026 13:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219378;
	bh=f4D77PEEk3y3gqHZTyW+WRM+vuF5+wY42iPuzlnwkT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gys2U4YlRUOaUOugj0Pi73Hsv9N4OjrIwnWMMvt66nIRrncei7j0ayez2OC18SXrC
	 M3ED2W6ZBsjsiyPC2wgxoDP6srxvhPWbt8NvXPd0qlj819CA75DZ+vljMeiL+Qe8Pv
	 C9IgQLVo8ilBg/HCv3QP7wLak+cpkz+kpcNqykxwxKe0sxQEPOx5jZXiQ521Pps/e7
	 2gk78pydI8zOL+n3J9mTkeu2K7mO+BOWKVnTK58tD77YSo9xQV40UcY06sWXCDQTmU
	 bgzsoQT1f2WF1x8KR+SpgCENH7jrAifVfQKMNVyKVthX7YHL7DHEVbHqQwTTLbjrrd
	 7vkzys4zviYyQ==
From: Sasha Levin <sashal@kernel.org>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	Jaeyeong Lee <iostreampy@proton.me>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.12 002/816] netfilter: nft_ct: move custom expectation support to helper
Date: Wed,  2 Dec 2026 08:48:43 -0500
Message-ID: <2026-12-01-1-daily-reply-0030@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128193642.1209064-1-mkbund@amazon.com>
References: <20261128193642.1209064-1-mkbund@amazon.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Sasha, would you rather keep it, or take a v2 that also backports
> ac46f3f35b6e ("netfilter: nf_conntrack_helper: add refcounting from
> datapath") as a stable dep so each object gets its own helper and the
> size limit works as upstream?

Let's keep it as queued, no need for a v2. Thanks for looking into it.

-- 
Thanks,
Sasha
