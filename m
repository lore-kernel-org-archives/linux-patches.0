Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915575;
	b=ooQwWlitxKeT7Vew+RAbxEEjwaEzr6JJ853RpKIcnJoQYD3HddXKod9OGNDbpWEtIZU7
	 btQRqwPVWXshi1vELCKhbcjJ45/Dhw1PDK2wBv35k9XuklhiqHY2X1nP/SezZdUEZfh2o
	 GcVRIny4fL3PflK7BknSoSN9JPWndfIgDDvrgotjBXQeR9of+AEZscNN3bYHr8sdc1TCg
	 i986K8PL609O0yBXTjfjrCBa/7ZIeWAbyKt9wLghR065jW50sqd65qkJijeONT5PQ4k8z
	 3+wvx/axBMp6kfhQne4MFt8Ja1nvJ9/EBIFf3bkQezr242NdmFIVctG41NN5Oiy0HaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dAmU58mPgLpQRR6s8iDFWJVNTCpchFQVndauozBM/gY=;
	b=Mq4QgTbUTGbgCH+Fv68Q45zAaC7BvYWuROB2GaQPTP+iGYQ+xwGXk6nABMiIumrZ6Ui5
	 jZt+0GUQrY76TnPVCwBi0CrkZu0k3f1wgbXK2edWXZswbNaqVy9VTpkKAuUFDxDt5uquG
	 kWa2ZyrA8GGGpeCOiq89h9HKOIEjBB3tLjYAinoCWlYMTm007jC9+B83ZoBG3DKk7efgA
	 iIyF6ccuIPW31ZmgHxwukiUaS1+tnAHxAfkWvDTjbZ6dIBpfsPI6azYEMtAjzlIeFhuVx
	 mAH4NdgqEkw8InWYyBQ6r6eRRR0VhcMEH4BYdtyzOL0VoAmz8vgI4D9G92rh4SSfA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mHGjCIxg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BADC606A327;
	Thu, 10 Dec 2026 15:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mHGjCIxg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF831F0092B;
	Thu, 10 Dec 2026 15:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915575;
	bh=dAmU58mPgLpQRR6s8iDFWJVNTCpchFQVndauozBM/gY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mHGjCIxgDaBkvPGwWoxWRvqFQht08jm6i27218FMt8vu9iYNz/0Jb5nMiixDKcB3Q
	 I8AyJ+JV2CMpQAQe033yGd98LSngQSK3kLMJui7qsjvACDOaJICZx7uR4AHg5k8LYf
	 cIvGfeu7MRGII6Ox0mgMSCL3+XsOMsUNkPz4V56U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	0xkato <0xkkato@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 082/502] ntfs3: fix OOB write in attr_wof_frame_info()
Date: Thu, 10 Dec 2026 14:33:50 +0100
Message-ID: <20261210134025.359877194@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: 0xkato <0xkkato@gmail.com>

[ Upstream commit 859d777646b56dd878b136392f3d03fb8153b559 ]

In attr_wof_frame_info(), the offset-table read range for a nonresident
WofCompressedData stream is:

    u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
    u64 to   = min(from + PAGE_SIZE, wof_size);
    ...
    ntfs_read_run(sbi, run, addr, from, to - from);

A crafted image sets WofCompressedData.nres.data_size to 0xfff while the
file is large enough to request frame 1024 (offset 0x400000). This gives
from=0x1000, to=0xfff. The unsigned (to - from) wraps to 0xffffffffffffffff
and ntfs_read_write_run() overflows the single-page offs_folio via memcpy.

Triggered by pread() on a mounted NTFS image. Depending on adjacent
memory layout at the time of the overflow, KASAN reports this as
slab-out-of-bounds, use-after-free, or slab-use-after-free all at
ntfs_read_write_run(). Secondary corruption/panic paths were also observed.

Reject the read when the offset-table page is outside the stream.

Signed-off-by: 0xkato <0xkkato@gmail.com>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/attrib.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 104a1fb2327de..1c089631fc8e5 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1500,6 +1500,12 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 			u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
 			u64 to = min(from + PAGE_SIZE, wof_size);
 
+			if (from >= wof_size) {
+				_ntfs_bad_inode(&ni->vfs_inode);
+				err = -EINVAL;
+				goto out1;
+			}
+
 			err = attr_load_runs_range(ni, ATTR_DATA, WOF_NAME,
 						   ARRAY_SIZE(WOF_NAME), run,
 						   from, to);
-- 
2.53.0



