Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517812;
	b=cslavxvcX7NW6AJp5JKJkTmkSiX9qG36W2xkBsEteiSdJL3PuOgmEZwphWxWYth+iq5p
	 J6JI91TardWrQhzKPI8uJ0F0GbwuY6T5g0RC+LZva+ytCYoyEkKeFXySDQsR2pVsUxkhP
	 paWhb6Wfgp7QE0uaxgPZKDkXpXbn30raPrX0z5pihDGWYGa+CKB+fNLzTmaQeMRpTa3KS
	 Hd49FgKNTdBK+5HqNpgLulAqopfCyoHFJAZYjFJG3IfggrD9Nzbqrcf/TFUF4AuFLuGFw
	 ZauZq3QnrT8rcC0Mw6wervbyZ6v3pZNlPH4fQEN+/9WcBd4t8C3/PqFpRABnf6C8Dbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517812;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jsL5PEItBrjsu92E2Tdd+X1r9jEdHEgOnI54mZn16v4=;
	b=ucdoGTk7rM/LMyYSTTK+IQfgQswlkHWctWteU8yVfJD/BGHQBWy28XVNRUa6gMpakOdk
	 rl9Di33/82c3irXqvvgnpDi0FQyVNsNIoSTzYXbpmZddriFbyuODtxeuSRM4LQutg8y9H
	 PZLCt0ZfE1eUDw+oMgeG6L911iPzrHpRwaHfws89khZEfO832X0QL1HPMe/W/66LIXZdi
	 qi0iycfP6xhON26hXVkVZj6OhmYrp/fAP79TDBRIRBBqnHmmp6nUVQfwXaINEh5BV8UtG
	 E8AXH4yUcDZnDBISpjmygOAfD/+wqK46LCcYDfxJ1M8iSkOA9LnSvu2ZnaHNISIYk6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B+BgcjtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AAF606A32E;
	Thu, 17 Dec 2026 14:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B+BgcjtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DBE91F01567;
	Thu, 17 Dec 2026 14:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517811;
	bh=jsL5PEItBrjsu92E2Tdd+X1r9jEdHEgOnI54mZn16v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B+BgcjtCHaaPLEO1byzC2Y22gJLNqJZLuprEy48z/ZVDUhwea/O53sQnexHXR2eKc
	 +hGJnIMtdqISPRSQ9wu3gFUev5b05UgWxZPNfJ211ei58sZ3vbigIVaVxayayjtMf+
	 Huw/e97ZBzaVdIqPgQSg8MrQqV9Ybb+36MR9UCN8=
Date: Thu, 17 Dec 2026 15:24:31 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Oliver Neukum <oneukum@suse.com>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.18 944/986] xhci: use BIT macro
Message-ID: <2026121724-cusp-starting-eede@gregkh>
References: <20261216145329.350441726@linuxfoundation.org>
 <20261216145351.610350108@linuxfoundation.org>
 <d9cdaded-8dc3-4888-9cfd-0d665232aacc@suse.com>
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
In-Reply-To: <d9cdaded-8dc3-4888-9cfd-0d665232aacc@suse.com>

On Thu, Dec 17, 2026 at 02:35:23PM +0100, Oliver Neukum wrote:
> 
> 
> On 16.12.26 15:53, Greg Kroah-Hartman wrote:
> > 6.18-stable review patch.  If anyone has any objections, please let me know.
> > 
> > ------------------
> > 
> > From: Oliver Neukum <oneukum@suse.com>
> > 
> > [ Upstream commit abe93f27cdd7838007703ff02d0c5f7fc0e5d7f6 ]
> > 
> > We have the macro. Use it.
> This is a cleanup, not a fix.

It;'s now dropped.
