Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598386;
	b=mgwECt47PnvXsK+L0Iz7o6iXGqalDNAg+pH7ntHp3A7vIOHamKPk9XxUewU3fY4ufLxT
	 7p4HSH6oxs8kctreLNc0fn6QpMfOQ08uF4haoM9Iy+CkqI7HgRl5zKdmb53kWRKkKoyZC
	 rWWYpG/2UAjmKHDyGWBv2Kh7CTbpjRHkAp9qHc9u4LO2WGE4k1w/BLFuKGnuTax5JOPum
	 IeDwam+T5ctzKiLQazhwDwwmco+V7oV5+hDrPAx2bUisylMX+LJyqiWQ/bdRe19ostx20
	 exgDcHQop4k2ygTrMdjh9x7Ov4QlhvLzvXm/+UD5f/7JuElyoBFupi0f64I2IGAdicQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zqUzt0BOFeADn8ETt78N0HVTRsLwYdsrgmk3WPhiCjE=;
	b=hCww/uF5h2cgS+ldWfcuTEgHRiQ/J9cjH4O9lDZrZjeWGuHdm1jgtVfFP98G4yJa3e1/
	 3aTxZA9xruAtj0h3C4t9ZP/oyVlKa85WeGGlKoGlWDHGk61IB2OsVLxFzpY25KaVz5wpB
	 0FPnXVKZ9z24fl49lI0hFGU6bw76fAD4M7e64mXsiue6aWGPjFmkzzmXrk3OM2xFHRauS
	 WKEfz6ow8X0kVAsxeax3Mi0fRHfNft42uCwkAGVF6NEKV7RAK5TSSLWdq43aiUhYFLYS2
	 RrhMm7LagEsYrNdc80IWUaYxa6pTbqfjXldYD1CUcLXsgoOhRi8OK0sl+pwKVllHqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt+mN9fB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43452606A33B;
	Fri, 18 Dec 2026 12:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt+mN9fB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D33221F000DB;
	Fri, 18 Dec 2026 12:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598385;
	bh=zqUzt0BOFeADn8ETt78N0HVTRsLwYdsrgmk3WPhiCjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nt+mN9fBgARJPRPEzecB3W+3TcxT31QpVL7uAbeS8oe1EsKqA4UmEW8Q03GCh25OF
	 xirPk7pxMn4kJjbD+cIDCrLf5d2UM6qegTH7cQs8+X5oyN03ahYNhWV0aIHv4YNQkj
	 aRnd41/RR3PYY7mktGc4lv1jsAW7fGsZg2tJGx3P+2BMiH83hIegs/0nl8cbMuQNG5
	 WFaw/4WULpVp0Yh2My4W89o48gevMDdOlslmWT6gbJAQ89b32GNEc1U05SogJ7jk/1
	 UqixGOypZp2Dz1IJg4iPUuuGsbFEOX66RdMWo9UMj50XYbcw7/YXMcHB5DmLPyyk3P
	 oa3eYQ+vlw+7g==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Jacob Keller <jacob.e.keller@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Rafal Romanowski <rafal.romanowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 165/747] ice: avoid rebuilding if MSI-X vector count is unchanged
Date: Fri, 18 Dec 2026 07:52:21 -0500
Message-ID: <2026-12-17-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <b40fedac-1d65-4a49-b074-ac20f83eb9c8@oracle.com>
References: <b40fedac-1d65-4a49-b074-ac20f83eb9c8@oracle.com>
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

> The 6.12 backport of upstream 3ce88c9ab2ca ("ice: lock VF config while
> changing its MSI-X vector count") misses an unlock on an older error
> exit. The mutex leak remains in the completed queue.

Thanks, good catch. I fixed the 6.12 backport in the queue instead of
dropping it: the ice_sriov_move_base_vector() failure exit of
ice_sriov_set_msix_vec_count() now drops vf->cfg_lock before returning.

Both patches stay.

-- 
Thanks,
Sasha
