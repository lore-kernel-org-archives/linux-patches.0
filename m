Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438486;
	b=VP1TBs12tj0eLdOMPRvUzOgY2BW/lZ80E1wmv8BAnnnWA53kXeWbgWigr5T5vwyYyKQ6
	 weEOCFfaVfEnt/k2hJsL0VTrJuwvRay25llFu4XtTLjNhPVglu4ATmU9uIe57Is4q//Rz
	 nleW5SOKt2G9G9R4ZW6Pn4DAtlRPNKEiB+y1gIXgo0z+ThtzsWRHQkXvPW48WTGoZEw2t
	 cbjPnCG0baMHMbRYRO64OcU6RGZCy+0MHYDMoYEZAylZVSgCuS51jY5egEEhx/QOMv5/v
	 RSLwnHn56R6IPLzQBRkZG04p1asGJF2FjiYSBvw1BHj2e9HgLOu0ox1VUoZvqWj/COg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cK5xRAytaIH/WHZVnyJAF1lvwBMa9uW1MCNYgttPFNs=;
	b=jcYZYvraheIaMXd8K8gScBK+tYOCAHPkmKSKC6Q548AMDsKCTzcbSMyezXkdcHZ6fddK
	 L+Od4BJEsO7fK08vrAENm7kdCZnGGM5jrj5M5gqppWb67AYLOBI6K1AGyXfBH97xRfDq/
	 w8HBXiFML0bQcnJUjUz6r+lrQ47aj1+VKRT4IID8Wicd1en3UrYpccypdwLl5LGN4Kj6T
	 Pjo6PjEuzBx4MIiRF+sxX3aTlaxiQiLDRsCxiwtKh3AXsRq2IBVxSE31lo5C/DTGvSHpQ
	 ZFeUSbg8OdTzJ5xINoaDWYzmu9qNFDjRlyyj/DY4ipcRq8NQr6SBhwWVIt7sAaDFzFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P3Q51pjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C08606A320;
	Wed, 16 Dec 2026 16:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P3Q51pjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03531F00936;
	Wed, 16 Dec 2026 16:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438486;
	bh=cK5xRAytaIH/WHZVnyJAF1lvwBMa9uW1MCNYgttPFNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P3Q51pjGcVdSWuie7CCVH92aIqIntzjjY18pgyt0xGauhhlJ8YEEWlKT0dybGnznB
	 A2D+hX3fOrCzgquQxErZrl4fuJSjKnsPZdNE1MwwSMk1n460Wai1rvVzcos0I+VSVM
	 u/16EaJ123Z3ikfhbB41plaFqjjTi/wOUIJAGAn0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pankaj Raghav <p.raghav@samsung.com>,
	Jan Kara <jack@suse.cz>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 361/986] ext4: set awu_max_opt to awu_max
Date: Wed, 16 Dec 2026 15:43:40 +0100
Message-ID: <20261216145337.900000689@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pankaj Raghav <p.raghav@samsung.com>

commit 291cccad437eafafab0357c5a3a990f995c96e67 upstream.

commit 5d894321c49e ("fs: add atomic write unit max opt to statx")
added atomic write max optimal to statx. As XFS can support large atomic
writes through SW, max_opt exposes the value that will be HW accelerated
atomics.

As ext4 does not support SW atomics, set awu_max_opt to awu_max.

Signed-off-by: Pankaj Raghav <p.raghav@samsung.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20260910100829.2532894-1-p.raghav@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -6215,7 +6215,8 @@ int ext4_getattr(struct mnt_idmap *idmap
 			awu_max = sbi->s_awu_max;
 		}
 
-		generic_fill_statx_atomic_writes(stat, awu_min, awu_max, 0);
+		generic_fill_statx_atomic_writes(stat, awu_min, awu_max,
+						 awu_max);
 	}
 
 	flags = ei->i_flags & EXT4_FL_USER_VISIBLE;


