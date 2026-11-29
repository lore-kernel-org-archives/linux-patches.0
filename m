Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978848;
	b=1bHAprUgtrTNC4MPCdRT3YXWYpKrKKShte43wRl9cUYrHnIr5CFKIohXlSg/oLSTHVWx
	 vbSHI3zn65xgIfXQ082x1YUwGfwcx5T7qE3dnJviMV48ydgQUG5MjbLypds5wl3XiqsE0
	 gxkkrgp/zUMDpUIa40Kob6mAUamK2IMCMmwSElYsTaFD5iZaRnacX1PqnGl9VoUEtSVet
	 FT5aQDfGp6x58Pbi0bVX1mUVv0hAus3SDJt0HtwDXWgFZt6Agu8byB+PPqvtJgYYcoT8v
	 g+enJ78j1ppWspTAvcTS7lS/7O7+NxXYEGN+fcTxspWHggs4lgB0MsMVPGk9HGQd0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wjQWk0tBjUnlfBR8fc6KOvt0Jq2/nFVJA2Lzo0JWV0U=;
	b=1C71wyY7n3mQS2SvrU5vgmDpgkXK1b9DyTQc2iWrhHfDN/Ae+Tdw8cjIENS9d+G9do8Q
	 yC4iogpqWbyyLqIjC1fqnkqZerVRbBUxGT7louT3dVFnunhWtcrFWLbnlFf4lWXyf0o6o
	 UDPTnHYxLg4LD+xeo5bAUWRJoiTrxKLG+XdATN5UdUvn2bFrq8PAoBV05w1M6AqjLBi4x
	 vgKuFu2B3riWtLXntnIcsadra7WWbzbqZtZBrnqp0oXysV30RweNdUBEKMvsQ1JCPSaEE
	 qoKE+4k9K9Laqt0KSB3iZN0pOCsv5KZHRNoSYnVPX/QzdzFTLhHIGJ3cdsM70r8/XqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2Qk1muj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC663606A31C;
	Sun, 29 Nov 2026 19:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2Qk1muj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3981F008A0;
	Sun, 29 Nov 2026 19:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978848;
	bh=wjQWk0tBjUnlfBR8fc6KOvt0Jq2/nFVJA2Lzo0JWV0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T2Qk1mujltDPd13NAwXoOieZxJdj653abT8j9CwwVPSWHvqyIz9uxiCwK/nHc63UI
	 2h0PlG5HAEL5ZnsLSAmjne7WWv2+Bbwbi+sM8wSC14ZSJKxO397qj+SYHndDG+9HEs
	 1Ne88axp2AK6GypwM4Z8Or+fDqfuydNd2uF9iT/g6mJSH0E3lS4lOnQhahijUOAxM4
	 nOAHJtpbjBs/Prnp0Fw1XkwSadCtYQCG+LeSOHu5ddfuson0EK3CA3TBVMOqV8HCEG
	 n/Kc01t5PedjXhbIzI28NML83pythoXXBiPiGz9wZJbx+jsP90oX9koCrrnnrtZNHu
	 KDulYWeuHVnRA==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 5.15 074/319] vhost-scsi: reject delayed virtqueue setup
Date: Sun, 29 Nov 2026 14:00:00 -0500
Message-ID: <2026-11-28-1-daily-reply-0033@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <07fc48dc-70fa-43bf-8d03-305fe587bf3d@oracle.com>
References: <07fc48dc-70fa-43bf-8d03-305fe587bf3d@oracle.com>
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

> Upstream already has 5dd639a1646e ("vhost-scsi: Fix handling of multiple
> calls to vhost_scsi_set_endpoint"), which keeps the first failed
> attachment from publishing the pointer.
>
> We might need to take the prerequisite before this backport ?

Yes, it's now queued on 5.15 and 5.10 ahead of this one, thanks.

-- 
Thanks,
Sasha
