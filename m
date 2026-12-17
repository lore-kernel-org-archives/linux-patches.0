Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498353;
	b=sP2DipjBNvyg8Apc2oSXMulNMISjPDGxnaSFW4Ttbf4Qo/SU5qV91Mc88db0NoL0VQ/z
	 gTybi7zOGljQqiSYfn8c7/eKQdX1+a1GFtySdYz7KBb9R0Xwy7VNPv+pCdfWino1YK831
	 EOm8xT18tmPfIRvnyRK9Q7Rfjb7twitjPSN9YTzYao1+V7s/ORL6G7VjxqwDx47vHbvIr
	 lMWUhvE0ZgX5nn6orFLt/UVYhiSrELaKMu4ueJkRoMk4x8gCCykv9IYoyUSKtBDxBWjGO
	 mtdiSTdPkqoxl4SVA/l3Qn0arOjmCUzwugpZ32dmAx89a6by+nxQlbObKmhiAibmiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498353;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JqHnQn7esjHAwcS4qqnLhXINE5ZTl9g+Yqq6fECD4mU=;
	b=eaZM7rbpSFpzfRI3Ln5Svj2zB0ZRKhkG0pbX0GPmtA9NNwYQGRK6wuZC1srvLRO4rSPI
	 1Ye0iktcz5gL6yWoNJhfvYxF8/SUy0+5yChR2k603pl1YOV96MRquhNJ1v7w7QEN5RQ2j
	 p46XdGSA1aIQCtXGkjBLU8jB7NSdAxvpG4Do+uxtXIsb1eTbG1aK43rhiK9PBqN4pCcJW
	 KB8gjLio2laqi4ooGdiFHe+V/WcS9upMGsK5lyqHe79V7xjZNRtm/GMNUbY3dJ7TyTB3T
	 +4KhasesnFCt06SguINRMofoJgEFM8K9K4qAJ0ENwyTTo6kJPSnqe7VoCIRe+U5CeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iE0BrduF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E913606A339;
	Thu, 17 Dec 2026 09:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iE0BrduF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA0F1F00936;
	Thu, 17 Dec 2026 09:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797498352;
	bh=JqHnQn7esjHAwcS4qqnLhXINE5ZTl9g+Yqq6fECD4mU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iE0BrduFyC4gmbenpJCZNIFrAjj1tXnJ+xw9EonShU84l779Kr8ymycormvgwCht+
	 kSghiBzL0gA4HmJ6pdErYEylK2f/Ar+pMp0urTJrzzJimscindT/ARIlRN1YSHvkrs
	 s1E5lu3Jyi2nl8/cfd9ZwWHs6033aIuPqG7DRAUU=
Date: Thu, 17 Dec 2026 09:57:45 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	Reid Downing <skibletz@gmail.com>, Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH 7.3 0466/1124] memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on
 probe failure and removal
Message-ID: <2026121739-legible-washout-f355@gregkh>
References: <20261216145342.712504757@linuxfoundation.org>
 <20261216145354.134416424@linuxfoundation.org>
 <5cdb50f3-d362-4976-893d-c22cf7cd8cb2@kernel.org>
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
In-Reply-To: <5cdb50f3-d362-4976-893d-c22cf7cd8cb2@kernel.org>

On Thu, Dec 17, 2026 at 07:30:35AM +0100, Jiri Slaby wrote:
> On 16. 12. 26, 15:43, Greg Kroah-Hartman wrote:
> > 7.3-stable review patch.  If anyone has any objections, please let me know.
> > 
> > ------------------
> > 
> > From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > 
> > commit a78ee2e05f7c7dd09e58ea615960105f78dc3c75 upstream.
> 
> There is a fix for this one:
> 1a509eca0717 memory: fsl_ifc: Do not dereference the unset global pointer in
> probe

Already queued up, thanks.

greg k-h
