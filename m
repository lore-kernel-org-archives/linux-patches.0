Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913940;
	b=DY0sGM6v80+xCPeJhu0jMzssw+u0rs9bDymIgiiFrOFpm6znsYEi1WbGvBnlkoKHnAgg
	 swyQyh2S5GQXkm+ZSQMKgGT4iH5rY6Ct4SJOTd6QBHAz8xuG5R9+9VvKbA1zPpqbDYgtQ
	 MVygYv6k/2dyC26TB7Oh4nmTdjPOo9T0WhohA160s9eFAgPNrGEbzVQdo+NC8KSZi5xox
	 n8KEHSXnOOQE2oUR/JFvp9I2Y52VdOhFgAk7WZVrsYV7luJW0y5dF5FxTL/cBPQajfl8l
	 9gAjHHFIZcMfkMOkqbLML0pnsTPmCT8M3uXl89gD6BVEohOnMCBSb3KSGreZBLeB8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/Vuug+1SbxZ4qSbkKr+WUnh7q93QoIk5AcD/KpWexo=;
	b=NLRpVeXZ1Qd+TTY8tgHL8/LKLAsYhSpuvqc3vV/4GEKWS6Zbnf5/QmL7aGa6t4cl23Ig
	 ay08ylxexT6+a/+KBwMGMaUxcbW3i7kH1DTWFhQndk0fDg8AGfWtaomA5v3mK4MwWxE35
	 d+eMjAeZWLGNc6Id/7VLnwMfau92smbsw2Ypq7AjAJZ00P9vnrzTu5JSACCeJ4NFyocSN
	 Tp0IXxLL9brkrm0S4q0ZUjkxHFg2suCtYLzHhMntiDqptbRTXtIe6UsjOX2Ri+YyC7fMl
	 WIbntrr/zHNf8hT2zmgowfmi9tG7V7N2SMfNoz+mmNhLS0NCzkBNM8KzuNAtGYvDkzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=akkuhbk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C75606A31A;
	Thu, 10 Dec 2026 14:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=akkuhbk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38C31F00936;
	Thu, 10 Dec 2026 14:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913940;
	bh=0/Vuug+1SbxZ4qSbkKr+WUnh7q93QoIk5AcD/KpWexo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=akkuhbk2iE2BfXNzLM+PXvlE3LrziIb9iSbBDMP5HARDT8Jsq3MpMkin9pZdyDTwW
	 mcndMV9quojpzIrVa11zramyQkDKl3XoeohIx/TpW7Az0x/56ERZJkTnPTM03on4sW
	 ck4uF5Y8z1BzbUEHqekQDmL2yF9azmh8L+ur8k1E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	0xkato <0xkkato@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 089/592] ntfs3: fix OOB write in attr_wof_frame_info()
Date: Thu, 10 Dec 2026 14:32:40 +0100
Message-ID: <20261210134034.661884502@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 5821f43ec040e..471887fb9a862 100644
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



