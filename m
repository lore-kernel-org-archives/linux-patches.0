Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917422;
	b=1pZ+T8QUUr91r6soFmUVhRXBX2FRpMynI7N1KadcSQCYG4J9R4+qiXApEM9e2DweJXox
	 c8B1EoNGt30LCYYvubqphbrHdWCMz2/rJWX05Ek/XG1ShwkyV8dKybRHUMHgPxw7fB1na
	 VZvE1R+glBYEWgioqSTFpnMhr91lsjcJE7+4xNDFMr91r7/0z7n0WK7M891Z1Zg/KSB3O
	 hbP8MgMudWrEs6l2HRrHCNvL4dfIrs63x82X8qf4WCtlc0F5U9KHEnM+yO5rWzmG92t9l
	 76pC05nhgRcGLSxj/0OZLvlWEGnKCGQhYwjEa/ILUeoo/pbZj4mADtyHIjj5VLZbcNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917422;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jMCRnissGoo8d75i9XMWhbgK5kcIbY+ZGMS5b3Pn98o=;
	b=wTQbQCzv/gOzJzvBzfcCAa3RFGi4Qa3iXqhCGWleJ81ElhRgI2yhhfJtl4nsJc/1+ZOI
	 jzu/aCdEwtb104ATpT6LZeREPIbgiWlO++ziqUCNO7LuE82YKqcU5S2luGk1tyE0tPwdl
	 NZtHN5guUmi5CGcax8n8T3c0daI/hnPr6uB8tlhkW6tbPYEcR+1Hk877IrAfIBGg2XBX8
	 XTAjnqn2tf3rSHsH3wAzhJNr9PMBzhi1qEWsHw5XThiVga4olS2lNAuFXsQG+vZGxQLCN
	 pbceHnqHTX579vGjdZ2uNu7/e9PJzILJPsVNK8/NeCOtXxdzvbbShHbJk9A4NQdfTzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=jw9P07NN;
	arc=none smtp.remote-ip=91.218.175.126
Received: from mta0.migadu.com (out-126.mta0.migadu.com [91.218.175.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9A6606A31A
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 05:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=jw9P07NN
X-Envelope-To: patches@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=muY5DUH5pc0nmb+2ndEZAEqAdYjC6xo/FjwlQ/MB2ok=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797917418; v=1; x=1798522218;
 b=jw9P07NNK+ZDZ8yizVE5WojQWCz14CELceeW3ouOu++P5tNSpKq7NaL6A+wRoS4hkMf0hhAh
 K5+ts3UzLuYF1yTG4yhCgleUJxD3xwF2L+MGrEbkk2AUvKrsFANCuVSZFiMIlLvLqtpubOLTCTt
 xQUguMqnbzXfgb7pATCMbJjCGMGid+0NhQyVdtlU4CB4Hc1xXfaOMI00/nmfznn9+SQ71+B2iab
 CM/zirvUIgGKQ6o7HtdA3V9+r8Es3DPET1D/dFWrMrPnxcSL150WYzS2zxXHt6ge+5DBqlTlVRw
 tcyzfkbsbYkkSUGlO05HAQKRaSinTqMXlPDBhnLLgWNPA==
X-Envelope-To: patches@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 94fe155685144b50;
	Tue, 22 Dec 2026 05:30:18 +0000
X-Mizu-Trace-ID: 94fe155685144b50
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:30:15 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Alex Shi <alexs@kernel.org>,
	src.res@email.cn, corbet@lwn.net,
	linux-doc-tw-discuss@lists.sourceforge.net,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize
 terminology in code-of-conduct-interpretation.rst
Message-ID: <ayoK56kBr1u2Fcaz@wyuan.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-152-sashal@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221171316.1184659-152-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:51:07AM -0500, Sasha Levin wrote:
> From: Chen-Yu Yeh <chenyou910331@gmail.com>
> 
> [ Upstream commit 3e65003c04d2bff9e1eb804a1c6fcaf3ffa955ea ]
> 
> Localize mainland terms to Taiwanese Mandarin (內核→核心, 社區→社群,
> 軟件→軟體, ...) and sync with the English original: rewrite the
> enforcement section to match the current committee/TAB wording and add
> the "Enforcement for Unacceptable Behavior" section introduced by
> commit c818d5c64c9a ("Documentation/CoC: spell out enforcement for
> unacceptable behaviors").
> 
> update to commit 04c4bb90ae6e ("Documentation/CoC: Spell out the TAB
> role in enforcement decisions")
> 
> Acked-by: Weijie Yuan <wy@wyuan.org>
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
> Signed-off-by: Alex Shi <alexs@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Hi Sasha,

This patch is part of a larger series aimed at correcting the
wording of certain specific terms between Simplified Chinese and
Traditional Chinese.

I'm not sure about whether it is useful to backport, as zh_TW docs
was not maintained from 6.12 - 6.18. So many docs were not synced
with English docs at that time.

Thanks.

> LLM Generated explanations, may be completely bogus:
> 
> Backport `3e65003c04d2` to the checked-out **v7.3.6** tree under the
> documentation-fix exception. Its Traditional Chinese translation says a
> two-thirds vote can **overturn** a Code of Conduct Committee decision.
> The English policy in this same checkout requires two-thirds of voting
> Technical Advisory Board (TAB) members to **approve** enforcement
> measures and excludes members who also serve on the committee from that
> vote. That difference changes what a reader understands about who can
> authorize a ban. [Local translation](/home/sasha/linux-
> cve/Documentation/translations/zh_TW/process/code-of-conduct-
> interpretation.rst:104) · [Local English policy](/home/sasha/linux-
> cve/Documentation/process/code-of-conduct-interpretation.rst:146)

[...]
