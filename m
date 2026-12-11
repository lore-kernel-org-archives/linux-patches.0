Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985808;
	b=k6r2Rh2MubJU6GjUaxhjLBWSe2v6cG1Q7i+UROB8MLiNmz3jet931rmfZsu0I3ogIcik
	 RAN2rlougjjYUb7rYptEE5yJmo5WCfbUZirftJOUqXO7NUYyt5mcGxzbS5iEXfeWj5FEn
	 HKLCOVDd4JVHErnvABRGAuytysPb86Yb3zVk9z0bwGqVII+DVcjeAKlyLLVotDg9tNYRs
	 qzbgz8Y59igNBW41qLpXSRgLraCfp7KV7nAvAU8HObrgckrbuOta+HOD9giRpKHm1Me8R
	 IuloEuy0Qeso080Ykg7bFIbMTdEd2rNDeNj123A2Ex62gvPOZYHnCJeHo5i580jTtwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5UjtIrRgjOc0p8ugmDtHY8/ig88v9982Z05w5PjvqiU=;
	b=Rkh6GXOLI8znDBRYFVTDAKqRjEqZamMpoMQdW3Zs2Boo7jCEwhh44N1b0DPdNsQf4jLj
	 dYrQdZnUPnU9gU2NjD6snxEYQSjPpOoXgw8XwRFQ2RKiXr4dHjMciIlRwwpl2BYl2Ona9
	 jCIKbzkUS++aDnHIO8AwVWz4GIGKJVXhl92Efr6XvPAFB4RJtCFE1BzMylaYCNHe0uGHA
	 7NMMZq4yEbJlWzFhh/DNulsHO35+mj3fh7jQw8EZvoBIG9ew5tgxn5g7Acx2I0p52UhcN
	 PuxX7a96cYxLFOngJ34ym/1e4nbozVtlV+YvQiBXw7JR5rQh6XyWpEhGcJ2TRsAwTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h4zraXBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BB1606A329;
	Fri, 11 Dec 2026 10:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h4zraXBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09AC71F0092B;
	Fri, 11 Dec 2026 10:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796985808;
	bh=5UjtIrRgjOc0p8ugmDtHY8/ig88v9982Z05w5PjvqiU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h4zraXBbyb2okHsFtlMEywtUL3F8W+YRL2n4zyU/I18tnKEqpOTlM4FIPwZ3dZqjS
	 afwEppaFnnEg90FjgqWQ3lm/XVRxl5BpyBvAso1p9Qc+AQ/LKDvHogk+8cple6XRBp
	 Tjh9N5VXMN7eWAxzaQ/JR5l8aYU8ud1zCKw4wsGI=
Date: Fri, 11 Dec 2026 11:43:25 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	Filippo Falezza <effeffe99@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.18 319/588] wifi: ath10k: Stop unanswered temperature
 reads
Message-ID: <2026121111-getaway-pregnant-213c@gregkh>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.210902359@linuxfoundation.org>
 <5d02177a-7636-44e3-981c-262fc03fd8d5@oss.qualcomm.com>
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
In-Reply-To: <5d02177a-7636-44e3-981c-262fc03fd8d5@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 06:59:41AM -0800, Jeff Johnson wrote:
> On 12/10/2026 5:36 AM, Greg Kroah-Hartman wrote:
> > 6.18-stable review patch.  If anyone has any objections, please let me know.
> 
> This was reverted by commit b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a upstream.

Thanks, will drop this as it's already been applied in the past along
with the revert :)

greg k-h
