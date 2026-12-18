Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585838;
	b=UT9pj8oywiD9RTK0afHhCe/zTtivrB6kAZhr5igtetYcacZ3QyP6NqkxBFdm9XoGLAVF
	 uqz+8HOxGh4UvhKD/UiKQoiZzD+/ujs5FvdXdY6LVWTRByy52woARwvQBbrLw2P3MK5QA
	 ya0jQfV/0qNLrGSu1dJw/SxRxnOA5MrCv1qd7bHTXORiGn5SVXO3GDljzziHWYTTOjEb8
	 wGhuB7VQ2GsUqBFVtdpdk3zLspnPPXRs11pRs2n5vE4PhoRZyDAhLxQlTN52dxkXYQKGi
	 vguAc4DPnUKXPjjSc0hMX3nlBW6gg2T7pNJyQwvAOlFd0JolbxjAhOUoPdeaXUSAXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585838;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=bUbVu2wuaRtwjaj3i+aM8/xH3wyHlzWaak6kdvtBl7I=;
	b=o0hR/yG/MrBv30nYdrXO7M8r0Z4QYeyicnDJ1gDILkWVR1ImVHVu7neYbZmQ1vQ0azeE
	 Y2ZER3J70kKV82+ZJScyuQe7WtjRK5DDSFAo2hn32HBR+IVUyBJy1y0hS4HcFxtumKSWO
	 V9rjtBbIiPIsni3WKztsTZ2K2IOn/FeV/3YdrrnAfanI4gFooBkK7hhOI0LHStk6OX1DX
	 zbgPHR60HfLJ6BQfrhfbrzz2tkrNQapNZngZOmiwJhD3TKmhSlScc2V2eIsZNbKnC0aMg
	 zNspYyXEKeq0f4thJu09gZr60iw4rfQgb3USdnsICqXvigTMUMWachN9fq1g2sFU43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jXjIFJkr;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65417606A32E
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65417606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jXjIFJkr
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jrMfC1lCwzMlqG;
	Fri, 18 Dec 2026 10:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797585827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bUbVu2wuaRtwjaj3i+aM8/xH3wyHlzWaak6kdvtBl7I=;
	b=jXjIFJkrimKNGU0bbGoa/MJEV2na2fPVaf8HzD9/ssFWZGkMUpim5kX3MB0yNp52543ouZ
	9wj6AEs70sxHzrWLCLlGB5Fs8cQuQWDGs6K2oYVdRdQOkmdzHr8LFSFiF1NF/aIA3397Ds
	CFWxCAg3aEFyEIb5xfRGBupRdIHD5xSceg8Kf2Fre2MERw2KG12fVfySvYnwLaPlL42jWa
	FrnF9/KbcXn4fOKC0gE4tUkfxqQUfC5tlAGZ40ge4qc03mTwOlD2FyAvUASXOOVnqGeVi7
	TAltcEPWNrTmwQjd4lFDsugtL+qUf5SjPkVlStcAyAwaO0TLVxhBl49iZGQqMw==
Date: Fri, 18 Dec 2026 10:23:45 +0100
From: Benjamin Boortz <bennib@mailbox.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <ayT7jDK4GVlSeQGc@bb-82jq>
References: <20261216145342.712504757@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
X-MBO-RS-ID: 583489b8f3a90b4b8d0
X-MBO-RS-META: t3tma9sxzh6ynh7yxffg3ua43deec6es

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:

>This is the start of the stable review cycle for the 7.3.10 release.
>There are 1124 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Build and boot tested with QEMU for x86_64, i386, arm64, and riscv
across multiple configurations, and boots on AMD Ryzen 7 5800H.
No regressions observed.

Tested-by: Benjamin Boortz <bennib@mailbox.org>
