Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053246;
	b=00omxYURLFzGb5J/5zqTEJNWdwYdg+SubqX/IPK1Cc/9L4Un4nmTweV4TGQ5/xqg8uFG
	 c6zdQgvazFp8x+XL+qlsgXUcrNWVhr4ENojs/7eARWurLx4OHMd5gB/sizM7zWC2saI50
	 momOl9ZIRj5xBeAlL8QRN6+W9WVd9eyqIJvZmKMsCts8TcrZxai3WeACT6WfrZuok4oUD
	 xpWqMvW99VC2+aQXWIqza2fWakUHPYmsG9BuG2eq56zZ6Jrxi/KgvhqpAP4Z6qWsf2kfK
	 ddy37g+rT3oK73SzRNvrzKjxSceyBGX7R5RTDshufUBOXzor4rGAhyW91+Qryapj8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053246;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4QiKwGTfoeK6TXdn72se/vxEbLtVN1va1cfwL6G/mt0=;
	b=NAeYEHTEKs3d3NGUJPINl+jMu9iqmXif0wue2Wy6atvY8Wabky5Pulz8Ooox9vxzAZL1
	 EQ2t5IJ2sIj2DJLGbffG+diZpGS6AlrQ1lLFujCj5HeStkiSDQ47zbxoftiKXXndaspi6
	 Lo+5j6Nllo7ZOGu/LFvAsMmqX0LMFrlWyUVamlldK7YD1Mkq1Kbmh+iqEy7QKSTNvxPOe
	 0/ogRw2KWblatvXB0E3zKlG4g8NpEXAiWfgZf3h7df5bqKq+5LZRh6CLAdl7x89o2JTXL
	 PVs6pS0BeCQjNym10YifOi0dkBP+fc/k9/+wvnL3jENZIX/cr6jaZ6SlbCv1H5wT1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I9rx49T0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1B9606A325;
	Mon, 30 Nov 2026 15:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I9rx49T0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299651F000C1;
	Mon, 30 Nov 2026 15:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796053245;
	bh=4QiKwGTfoeK6TXdn72se/vxEbLtVN1va1cfwL6G/mt0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I9rx49T0D33dIA9PXD4yyAzH9aiPCGW4aYmfp6WllkzOpQ4uLzpIL6x1wK/7oj5JC
	 SjgCOG9I5PKqPxtG+ziPZv/1KmkNd6zaoBg15ZPILTlB4aVhHEtLQPWNcNkf4bHMDf
	 qz56LitJ//mpmHyZGPY+Zv0ZKoUGnCJSCpL3kjEc=
Date: Mon, 30 Nov 2026 16:40:43 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	Filippo Falezza <effeffe99@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 7.3 0061/1005] wifi: ath10k: Stop unanswered temperature
 reads
Message-ID: <2026113034-hash-despite-c818@gregkh>
References: <20261125143821.729802100@linuxfoundation.org>
 <20261125143823.169938067@linuxfoundation.org>
 <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>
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
In-Reply-To: <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 07:08:28AM -0800, Jeff Johnson wrote:
> On 11/25/2026 6:23 AM, Greg Kroah-Hartman wrote:
> > 7.3-stable review patch.  If anyone has any objections, please let me know.
> 
> this was reverted in Linus' tree, please do not backport
> 
> 

What is the git commit id of the revert?

thanks,

greg k-h
