Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914672;
	b=ImZ9pZrWP6Hxts0oqoOiV8WTPsoMgVckNlHtcr51x5iGZ2xFV9mZ6NJhPDAFczDT2ArH
	 xKebfVOVaG1BUKdmco3l9QiyYEZ2GSGhoBswQARXZql9pxICkGPM8mBHhiz5lGXDU3tED
	 ndf7vbpilINb5ngDwfvzGZmHZE31+0rEs2XAo6S6qAlfHf3YaVqyGd3i3if14nsTzBBKk
	 fEekD2kFZPKihIFE49YnfyRNX0Rsp7JY4H7eB6WXjudeiI/5HUe/dZZTmfAN+xeEk2rSO
	 XPhZgurqtGMBNaEHmMZv8DVot7nWyG/GI38x+Goll6wKTCJNRZUDRAudkKH7EKcEWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvnwMiCVC6hbqi7MjppRzKWl5DxcqRmy6Uuvj6b4nG4=;
	b=B4ZOrnxEXiDsUhhGwRavYAGDpLu6iwahZYDueF9P0B5WhYkAZEsc9OeEEsnF6oCDh1sn
	 Fh5stPJkIBL7E0ax4bhBd88dNHOgsUgcv5PQleXoztLN6CMfXkDJYh/Rj9/sR36SQTBtB
	 Rpm62pxzPrma3wCwjnyS5+5Lo7wKwMeARNC6Vs00Nn3Fcpfu508nYgzTgKOwopVZGMGhb
	 jHTk4ClEz1KYCYpPFPJH6YuVByfT3mpWq/U2qgfNH8LPntztUASMTl7e5ieS0uXa5RZUP
	 XqzJj1QKgDMnlX5Y1mZi31K3mkkaxG0LNre9Kv0GbGOKoCKHOsIDBNGY9AkjcoedWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2TdvSKxp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE47606A31A;
	Thu, 10 Dec 2026 14:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2TdvSKxp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6129A1F00A11;
	Thu, 10 Dec 2026 14:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914671;
	bh=HvnwMiCVC6hbqi7MjppRzKWl5DxcqRmy6Uuvj6b4nG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2TdvSKxptjbd/j3UwPMfXOdji54fTynA82Ddy9qUhFmCRZ7f6K7uzh73zvCntgOCD
	 DMxFjMV9KNGMdQm5ZbTIP52ZhreOhGlo7FclnkpHcO4OlsMsEhKBIoMS7zhXM7yS4q
	 HKyfRUOIXbuh1V6BndD/e5fvbDyAEVNOL+G8SWKU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 313/592] lib/buildid: Check the offset before __kernel_read()
Date: Thu, 10 Dec 2026 14:36:24 +0100
Message-ID: <20261210134040.356591399@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit adfc32b685e82b11c7a89dd7c3f489e0a30b27a9 ]

sysfs overflows the kernfs read buffer when a file dynptr reads a binary
attribute at a negative offset.

__kernel_read() skips rw_verify_area(), so its caller has to reject a
negative offset, and the sleepable branch of freader_fetch() doesn't. A
file dynptr has a size of U64_MAX, so an offset of 2^63 or more can pass
its bounds check. sysfs then grows count past the buffer that kernfs
allocated:

    kernfs_file_read_iter()
      buf = kmalloc(8)
      sysfs_kf_bin_read()          pos = -16, count = 8, size = 84
        pos >= size                signed, false
        pos + count > size         unsigned, true
        count = size - pos         100
        sysfs_bin_attr_simple_read()
          memcpy(buf, attr->private + off, count)

The fix used here is to check the offset in the sleepable branch, as
rw_verify_area() does.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-3-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 123faf1257d68..59f7deb21b1e7 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -126,6 +126,12 @@ static const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 			return NULL;
 		}
 
+		/* __kernel_read() skips the offset checks of rw_verify_area() */
+		if (file_off < 0 || (loff_t)(file_off + sz) < 0) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		ret = __kernel_read(r->file, r->buf, sz, &file_off);
 		if (ret != sz) {
 			r->err = (ret < 0) ? ret : -EIO;
-- 
2.53.0



