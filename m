Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917072;
	b=dVRX1uMciLFH7PMpnNKOI0SZj/FPZQXtVcDraXFsd+b8O6wOwSf3cbq6FNo+dmQhEb98
	 Kg878PDUNV9L/okUamQ8ByR3KBHTQIpBmEeX7b7uM8cUTOhFoQkVtIKeOjlkfOE2ja+QK
	 cIgzEyEOekJvSmVki/i5Aez0A1ey5fSEI10kcIRQBo4aWot9TEfJ1IKMvmAZEhGoUdjcl
	 +9VdkwHLpF/QKp7ra9KTI6DoKAG0JTQI991mY1+0Ei9BT3uaCX7NDvHpWMc47QHXozdvt
	 4ohs+36dDyTpb/7YJ+wlYfLqDhgRRmyJiHVY9mvTwdaP0domujcEzjfPgnFSqqZNBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gy72IimH70FF9n4MvBTcm28f81oADuApj9GU+6l+4FE=;
	b=j6j1uafAAbUxjkXtURBqG5Y+/V8O+KyqmMzE5izkyK06HRrlE1LGJiAgIuPl5FWH2Vpv
	 2qlEBeyyLTK/i70oQBEgRJNTbtcsGCF1iN+3U6+EK7ZQuo7twNnsPqywM7KdNEPR51MO1
	 zi2Rv1kJOy02JGGhZffZbMKQ0dFNKAKLXGITulZ5gvdvhBbM9ZdUsuZ9kFT/Fkj/YTXIQ
	 OqJ/jkkpk3sDFDjJJJ974ewvUJSn/CB07wF41anwjuUikSzmDbqwaasf7rxE+q4z41fSe
	 XsAOrLpHdqeT6K3AZXRYRpseDlH5Jv7w4m4m3VVzPSuWkQqsGUPvsoikk6KopbJRHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2g9Wq+14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7002606A31D;
	Thu, 10 Dec 2026 15:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2g9Wq+14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456C11F0092B;
	Thu, 10 Dec 2026 15:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917071;
	bh=Gy72IimH70FF9n4MvBTcm28f81oADuApj9GU+6l+4FE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2g9Wq+14FJrYWsIYnAc+u0yh+B97Lh23ICyrLmIkorF6zPYma3Sf/7Cl75LaPDokC
	 OIqobQRchD6H0HVAf+LfBIuW+7tG7fedG5GR/OUCxEqer9fikZSkOo4iVYviT1d+Wh
	 /SjKU3WVDbgjBttDZCev9sSmGeQH0bA38R6Q85Js=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	0xkato <0xkkato@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 063/443] ntfs3: fix OOB write in attr_wof_frame_info()
Date: Thu, 10 Dec 2026 14:34:26 +0100
Message-ID: <20261210134021.583439076@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 503b38bd350b7..5f630206cf94a 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1470,6 +1470,12 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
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



