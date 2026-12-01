Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104122;
	b=t/OQEzYfuQ94SbFah31kNSn4QYNXj+1wrgV752o6J4o/XbCasyoW6Ia7iQQMFdl/zDFR
	 JMLxhvQg2SdDuRv6hlh7ifwGp2+/XAkdlOXVB5+Zu3vdWNWvp8RumM4RITXBVhMeUu+aQ
	 adgZmJkxxQM9MyDpV9uMqvw6LwcwOa70vWJFxVQ++7Pn3eNZjm/1Absxb2Xkk34lrXet3
	 vOTlEUAcsJsG0ZUSFM+766S4p3zwZw0XEccLeT+m48nFNXxDEIFDuI2WInWwawUdSu5tm
	 lA5XjTSNEAiHULmapFAjlHFL4MqF0dvKzupZBEH8lX2ROp20w+GYACdaZXfJXi33SkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gs8VUR/f+p5FJoYnF1DzqP1Pk+vzeFtS5FpYIE+/aRk=;
	b=CsUdVL6SIN+YQm5tMkT5A3Tm7fDGvlSqsKt98HEu2XHbvlVtMZ2Y26K6HGzQVsGMPYGL
	 WlBj9pL6KvW7x20406IRvEnjqox0hLrdodNK5+0KVlX9tc1SdTied2A+dvOJb4Iq5i02w
	 6IbVLuOm0ae2zwU+GixU1R9G8NT3cj5Z1oZxjq46FJmZsMfUZsVFixO53f3soy4OP08gP
	 e3W06mUYG5JAftqD7Zx1mB1kPm8Wu9pDXkVQYk0p1KLvS0Njbs5b+HqdU5ZsGLnDPnqDJ
	 TxI8eUfmZBsYE2heEzdGTAveVU2IdRahveU/pdj9fBzr4iJ3usC8aspcZZ6lpKkPdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UVRFOKWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C5F606A320;
	Tue,  1 Dec 2026 05:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UVRFOKWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A821F000C1;
	Tue,  1 Dec 2026 05:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796104121;
	bh=Gs8VUR/f+p5FJoYnF1DzqP1Pk+vzeFtS5FpYIE+/aRk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVRFOKWDHE4G40ftQoPlBEYZtn8FXQYDt08+kkZopt5hib7BAtyQJ9oGVcFswEizJ
	 U8YFbIxBjDQxrP+L7M05MLgwbmIh/da7V/KHe44ZblBuIxgnJZuJS7ginHGk8JN46E
	 xQFxIbRz5X9N0HCctrqe/UqLgbY4ja3eADmcT6Ug=
Date: Tue, 1 Dec 2026 06:48:36 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, stable@vger.kernel.org,
	patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 7.3 0061/1005] wifi: ath10k: Stop unanswered temperature
 reads
Message-ID: <2026120159-calm-elite-25f0@gregkh>
References: <20261125143821.729802100@linuxfoundation.org>
 <20261125143823.169938067@linuxfoundation.org>
 <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>
 <2026113034-hash-despite-c818@gregkh>
 <92ad6d85-80aa-4a19-8843-4afb8a46226a@kernel.org>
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
In-Reply-To: <92ad6d85-80aa-4a19-8843-4afb8a46226a@kernel.org>

On Mon, Nov 30, 2026 at 09:02:22PM +0100, Jiri Slaby wrote:
> On 30. 11. 26, 16:40, Greg Kroah-Hartman wrote:
> > On Mon, Nov 30, 2026 at 07:08:28AM -0800, Jeff Johnson wrote:
> > > On 11/25/2026 6:23 AM, Greg Kroah-Hartman wrote:
> > > > 7.3-stable review patch.  If anyone has any objections, please let me know.
> > > 
> > > this was reverted in Linus' tree, please do not backport
> > > 
> > > 
> > 
> > What is the git commit id of the revert?
> 
> b1ed5a45b994 ("Revert "wifi: ath10k: Stop unanswered temperature reads"")
> 
> It has neither "This commit reverts SHA", nor "Fixes: " tag :(.

That's why I couldn't find it.

Ugh, that's horrid, Jeff, please be more careful next time.

greg k-h
