Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434608;
	b=IWvAinPF9zRcbNVWFDPK345VhtGOM7bbpK3b7hpdRH3Qc+ufJZNgdzZEZ4Dx1f92BzbJ
	 QSnuKVqU9aoIKd47PWgEXhgfui5PJhDFLimBX1SyMFXlVgS8bbUGq55fhvC0WDD2UFdoW
	 jqUg3fQ7T12LcmnAvbwvxFb35QUzii86bIcteF+tYBR4HYoFIbAT198K13/bumMdDDPsB
	 CIhFXn3zADcsKfH0R89tl7RrcFCCbq/isIGx4asI8KNGnxbt4v+3NQX63MayQynICDEME
	 yb/t6xuDi7j2FeGc27POLOPJDFXtpMp1P6u/+FIdBFfrJVUO35zvq6jniqHULSLAuJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r9aXucQFlnNdMyUSE4sRPWkCO6iPgu8Nm5WhYphviq0=;
	b=V/68V9+mDidgREiWhhRvRLvOU+4J+VSnu9XrSog4Y7ICw5UPUZcjq9TiTHaI1LDTmjIp
	 FpDRKzPhzVkxIaN137767cdTacF/+p/AjNmIT0t96jEIjD90Ibx8mKmMlSRkgeg9f8Cl8
	 VNkil7pGECKqI0sVKUulFe+rSw4NlSstnjW5gAbuU6M0W+HztvlYtRDwty0V4fgbtAtdd
	 wFhNylJ6BjVxDVTFqiqrG4htKKSYSx+p2+nXJpXzQEw9MiYGkB2Zk3nQDUkoxauvJFn6/
	 9KZZ6Wp5mt2JScpginv0/gG93hjuEP1l1GYi2FzhP25tDihHEHY8AQL/Rb+VEXx29eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bq3lJMJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66480606A31D;
	Wed, 16 Dec 2026 15:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bq3lJMJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06E31F00936;
	Wed, 16 Dec 2026 15:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434608;
	bh=r9aXucQFlnNdMyUSE4sRPWkCO6iPgu8Nm5WhYphviq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bq3lJMJADYvU3TK8zvid7JjO9UJnLC9YIfkqyEbh6sua+pl2aWXInW5yxIcdzTx4A
	 pKybfWe98kMXMSMr1ncyGSHQGs5zH9EQifgqCfr5WW26eXq2ksvhOW1NijcCMqHC5m
	 G12soCIpmg0d3Kopiz5T7bjvIVi0nZa/IkQC0tRM=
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
Subject: [PATCH 7.3 0404/1124] ext4: set awu_max_opt to awu_max
Date: Wed, 16 Dec 2026 15:42:25 +0100
Message-ID: <20261216145352.512465782@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -6360,7 +6360,8 @@ int ext4_getattr(struct mnt_idmap *idmap
 			awu_max = sbi->s_awu_max;
 		}
 
-		generic_fill_statx_atomic_writes(stat, awu_min, awu_max, 0);
+		generic_fill_statx_atomic_writes(stat, awu_min, awu_max,
+						 awu_max);
 	}
 
 	flags = ei->i_flags & EXT4_FL_USER_VISIBLE;


