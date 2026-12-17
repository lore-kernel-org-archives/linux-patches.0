Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498356;
	b=oQfwCU/Zz6DwBZso6UuST3eVEJuS/qfjQ/ukagZ6cGppUYTUeYcNXNGU5OQR6CyyVJbU
	 CLGBcY1nANYqqr6162QNjZQ89gUfpnUsILVeuN91AhUgD3PUSc+G7I42Mm7wTclS4tIvr
	 W6305WN55aeBlUy/zZkHCKD3VLAGXR9rLZBeUNKEXOI194zPwAOsJ89/4kZ3JZ87xa4xn
	 jrpG60jowzMLBSaDvYKS5DHLKmM/O7A26lAIf0kKe5XrKfZID+Vf4+5EbcwC6rWMTeykT
	 wdN2mrx9KsTzk9Uw+4Ivu8c0S85N1gSY3ItoOicDnk+j2T4FOvw8IqoqsleNCjR+N8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PQbxcp0DA2M7RYSchd/XOsvyVH7Ge46cRNlp2AiP52Q=;
	b=COPXDlZIczmMhN3skophyJnmqxC7n+EabDYFPhnXmzuTMrsukZUZTA2uqap/k4eA3vwB
	 IRoTJCnrrXX8qCpH8GzSDqY31663u8557o+LW93goxtGSGYGO1fbJwJV6cUuGHJf5vMGa
	 YAKYgyjkTkZ695HrJDFhZ/7BAxbVBP6NilENo4dgAW2t8AHbvdAgVY4KMJl/0I5rwIJZQ
	 3uOZAy0F8s4tdS98HMTncQoeSeIDPHPOnHrN5Xu2fixmX7ZUGP1o4QN+4q3ZBw0ZzWI/H
	 YFOYb1nLcovbXYr9tpMy2tKgXR5bXvqRXbMxIwpJgtO+TTH6LGhXTiaLYbEB0I+JlHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P6mlKtc5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002E8606A334;
	Thu, 17 Dec 2026 09:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P6mlKtc5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7241F00936;
	Thu, 17 Dec 2026 09:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797498355;
	bh=PQbxcp0DA2M7RYSchd/XOsvyVH7Ge46cRNlp2AiP52Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P6mlKtc5tZUguGBwWbLpMvGqH+xU9G7WB41r12Z+tJqzDjGIIMIuiVXdnHjniRQrN
	 ZzdyvLGobEAi2weYZpP15hQE1dLfvqfNAPfUszZfQIEHVAmg8OVQpYAcR6jub3AJRx
	 X8jp9sTQ6NMCBIChH4AJOOuki0bZfzfPK/1bmp38=
Date: Thu, 17 Dec 2026 09:58:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 7.3 1113/1124] kprobes: Make optprobe optimizer
 multi-generational and asynchronous
Message-ID: <2026121714-tameness-hence-a5c3@gregkh>
References: <20261216145342.712504757@linuxfoundation.org>
 <20261216145410.752650784@linuxfoundation.org>
 <f7be0462-c169-4299-8e4d-ef005a7262cc@kernel.org>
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
In-Reply-To: <f7be0462-c169-4299-8e4d-ef005a7262cc@kernel.org>

On Thu, Dec 17, 2026 at 06:56:08AM +0100, Jiri Slaby wrote:
> On 16. 12. 26, 15:54, Greg Kroah-Hartman wrote:
> > 7.3-stable review patch.  If anyone has any objections, please let me know.
> > 
> > ------------------
> > 
> > From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
> > 
> > [ Upstream commit 06e0d3b89da12f24ed5ed434acc8e2cb504f5e4f ]
> 
> There is a heap of fixes for this one:
> 0be7a931c5e4 kprobes: Disarm disabled optprobe on forced unoptimization
> ce9bc14902d1 kprobes: Do not disarm unhashed optprobe on dispatch
> 1ffd6efb1b58 kprobes: Arm reused optprobe on cooling list
> c8c1e4096830 kprobes: Fix UAF and queue cooling probes on forced
> unoptimization
> 081f8fba975a kprobes: Do not overwrite jump instruction when re-arming
> unoptimizing probe
> c55722233c04 kprobes: Re-optimize blocked sibling probe when cooling
> finishes

Yeah, I added all of these right after the -rc1 announcement as I
realized I had forgotten to run my "find the fixes for the fixes"
script.  So all is good, thanks for checking!

greg k-h
