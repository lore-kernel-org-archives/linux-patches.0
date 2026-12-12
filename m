Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091787;
	b=KtELoKDW5qysFCJ2FOIVo8XVnlrpZuJA/ak7uMDV3CLJFL1yLGJrCpSN35kDmiDF7+G/
	 MrdpSqYPl3iCEqJdwgFR/5Y2/drJl4LuMZja8vbpuB7/1h+QF4quxYE4Qj+KOTlPfcU0X
	 xonRa2aKNbp/frsnXJOiCWQ2AjZ5OoDqtvruOgE6hLx/9+2/T9jzEiCOknijAYppRgDVe
	 Pd3iCBxcoobb3+J+hpEbIDWcmqC8mtACuDu347ppMKPKxGd6KSi+IjAV53gI6+ZJY0F6O
	 BO08YkJOpM4HUG4MXvFErYc1DaQqzWzCKgkHMnJetT0Qf9BfQs8RAhD2slnJUa49i1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091787;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G81v7sGPyHLrQq2j7ctNEESd6Ol1KVtPEFN+TI+wqzM=;
	b=38iKsa/IG1FVz/6lqeWNhGErjxPH4AgpwIQPQfNR7bzUsdpeciDpJaSXCF/WN9x8VeRx
	 c22d1to3AkrESujo5KlXg2OegPs7B8Z3sugaJWbdCyWW9XXRL+hhvyRidflfjUH5f4QC9
	 SV1Sgo4UlQ+VxOnEUYk8EFjC+MPLEyLF71BQvCt085ccatQY0AopVTv3EQ6E7hRrFEeAL
	 JGw3ZvxXKiZy6mVpQBKA2o4dux+bCNPd3d7QCPz3v1jr24QMzhn7KtHjBZBoAWZBS2I5w
	 gmSf2QgRs+Tj6tUnlUmtQ5gSZ4QzmiKroZzOoHeN52rrvf1v4qFLBd0t9gGT2jp+wdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cA8PwuDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEBE606A327;
	Sat, 12 Dec 2026 16:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cA8PwuDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BEEC1F01562;
	Sat, 12 Dec 2026 16:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797091786;
	bh=G81v7sGPyHLrQq2j7ctNEESd6Ol1KVtPEFN+TI+wqzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cA8PwuDtlW36LmxKRtPrmf84Uq/LYU1M2evtRls0lHaVh0LJIe9dOYe1SOOpOLucq
	 xDqdborFIT99jpeNaI0rWJydE6D06hmsjGiyUAKynlrnWasn6h2XoTMK6Ypmth+VMZ
	 poCXc9n7V0Ef7NdpxPsZsm0pyiPLHI0nG82N5PvA=
Date: Sat, 12 Dec 2026 17:09:42 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: dennis@dsine.de, mathias.nyman@linux.intel.com, patches@lists.linux.dev,
	sashal@kernel.org, stable@kernel.org, stable@vger.kernel.org,
	yiyu@yiyuzhou.io, linux-usb@vger.kernel.org,
	regressions@lists.linux.dev, michal.pecio@gmail.com
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Message-ID: <2026121226-rifling-princess-ba0b@gregkh>
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
 <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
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
In-Reply-To: <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>

On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:
> Adding linux-usb, the regressions list, and Michal Pecio, who I
> missed on the original report. The full report is here:
> 
> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/

Always properly quote emails, otherwise we know this is just a
LLM-generated report :(
