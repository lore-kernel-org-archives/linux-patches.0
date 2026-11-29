Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978810;
	b=rtuwdQ4sTsCZL17kzsM1Y1MqM4Fq0OSvFoi+Uq5/TDOdanrOC4BcCUaRZBUbH/QmqJVF
	 MXmDPQx4ijofSI/7lM+obvdnnMYg2u1UtCrT2WQz3yFnCQ3sPHwhd9T7IOIp9709YuVUG
	 KVuJmCsE8d9LN/49PnmXVZV3X/3ziw5BQD1/F8XUEeBJUhXZdAXbnaX4B95IL6kX8F82K
	 OwrUVh9Xr4BxMYXqkpNnLER9pJKgmrPdiZ4Rz2/wPbezSV3OxR+Xc4dMG/F3c/l9iQX/R
	 EhlijDYK+nRllGZqbhftR9eLSj2wrI8qARJvpdXjNhdPILiUT6SKBvN6dfKtIY86U3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7XsRc845RL7o5ZUhYnGOXbCl9dDFQNr+ysxFobSim7Q=;
	b=jojPWXIuVFmivfbzYG/zPj6IAibnYZbh7jswvSvCGfeohcEonMlA3SjpsdB2CXAP6Xnf
	 BDkeRbNqGZ0prBLNFyzb7Dpgpjprz1thu/WlR3iF1wdp1DwnboJFXf4o37TK0Kv4Bm2ze
	 vF3opV/zj227JlpZay3PwKkF1Nhs/b0LUGuiah+QMi9Nkt9p4ycATThpZ/4EaRwqIkY0J
	 eGTQaktKvPRzAPqxylKLLcKXktDyVSaicrxuioO8hFx+BhZ0VkY1bp1RHA1CK5/7D20GW
	 zo/L2n3x+HMO5I+cuHH5hYQTVKrbW+UF4z5ThMuiTeRgXfn2HvUlGcBaY5Qd87YgZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUMEA42O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C401C606A32C;
	Sun, 29 Nov 2026 19:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUMEA42O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EA61F000C1;
	Sun, 29 Nov 2026 19:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978810;
	bh=7XsRc845RL7o5ZUhYnGOXbCl9dDFQNr+ysxFobSim7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jUMEA42OijwSCFfWn7FfXnN9OVYyagqisa+sDseApuwyu1w73gWzXtxqLCl78Xhd2
	 g5xyFn9tFIKfalWHczTrwCmIiDfGR+5OzfKGXWpOscp8IGiwpsK7SrBNYNKV97YR9Z
	 eKHOWXv/BUzE/lEIGg+peHgw41wxTok4YvXHdfKOKgPvGok8gscnI8rwE7p+B9xADm
	 cwqZPKOsCvWEL7qkGT+efXLhhiKTAgbXzUkxJm9BejFP5WERVHQBGLZscJMJ5bCiaT
	 hvfYu+TzJLeho+bK9Z2H5093Lmp0+WFkMuIRlq1IcPFktKc0Jeb2FL6CBZ+hkVLEpI
	 1GIBq4gV3yQYg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 320/816] ovl: allow idmapping overlay mounts
Date: Sun, 29 Nov 2026 13:59:33 -0500
Message-ID: <2026-11-28-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
References: <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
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

> Please drop this standalone enablement from 6.12.y. Taking this
> prerequisite commit to 6.12.y 21b9aa3b8025 ("ovl: handle idmapped mounts
> in ovl_permission()") is insufficient; So lets drop this maybe ?

Dropped from 6.18, 6.12 and 6.6, thanks. The umount sync fix that
pulled it in, cb6c084182d4 ("ovl: release the upperdir/workdir in-use
locks before the umount sync"), stays with its context refreshed.

-- 
Thanks,
Sasha
