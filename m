Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911694;
	b=LWA3U7OcI1TiDnaI7q4Sv/wK3E6JK5YeHce7E+mqoYdpoEoscUkC/YZdw7lSfbOKAyWp
	 p2X+nBs/R8aGyLu8zWusAbiBOC0l+R/QrQNjNmpONLJvYdkQPW/DKAXlCPZUpiqcZnAan
	 0mrWFtW9/o7bLcnQPhIDx590G0uojYJjceDW/vTNi+UypGSISQ6jjrCVMVc9qfQhhFzig
	 VOtfvZ2qvijE/BjhDO5Vw3W5O5yiBJOM364Y8ZiJRiFv5vgPvLRbjBljuAVz4g+MGvivQ
	 k3MJ1pVTL2+A3uyhOlzadu4O+WYZEmmeupfiemNKK+hCmaDhpEu8T/aaKDCGix0aQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ahE9x59CmyIaUHakHChTqyNxqdkJ3Yz4/pULo4kgtz0=;
	b=0KHguVOdiMyU6SqgJFQfiIWKakjElFLlZgWKbaX3xwSTlLd3Kv73+wcNa+oq1VZFTSO/
	 lB1hTjkMjh96hUzcVRNqALfbJwSkVIbnzLWvMJAw8oQC2OtAdJQCBZCFVSvg1Yv5HgdY8
	 r+EEwfs1mDqxbiQqWSgeNIcxAFYLfc3KkfTdyk1HlexrF89uPmRj10cgGlD0mt2hxQadf
	 dd6LEGMB1Rxe8A8twGVd80sHk6F0g8QdHiijSQm7T9eD580YyjfmI+dc1kcP7ETj8y0ol
	 QOlISjJ3imEdBszskqEW8ua/8Cd0iE11RXARnCXVJwqtaKc87WTm9Ma/wAEug0f4LZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tsddw+1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E9C606A31D;
	Thu, 10 Dec 2026 14:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tsddw+1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E548C1F0092B;
	Thu, 10 Dec 2026 14:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911694;
	bh=ahE9x59CmyIaUHakHChTqyNxqdkJ3Yz4/pULo4kgtz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tsddw+1NfhvGmP9K6VHxXZtADb2z28SQDkNqIqXibVpoFtWL1JnAqOo0EFQwZUzl1
	 JHbNW36cQIPx/F2PfIw0f3Aw1/cxKHGCbKjkdUjcJjIg15oLwYU9NaclNgDEx9ccrL
	 HAxG+Zh0quEwPj4oACEa/jz6oB8HbDU+B4JS4huU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	0xkato <0xkkato@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 049/588] ntfs3: fix OOB write in attr_wof_frame_info()
Date: Thu, 10 Dec 2026 14:32:01 +0100
Message-ID: <20261210134033.290536494@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index fc46e936bdbbb..5989138b34cfe 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1485,6 +1485,12 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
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



