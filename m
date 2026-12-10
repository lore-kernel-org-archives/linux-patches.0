Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912519;
	b=oFZYXCsmy0vlic4Axw5HG327AwH4sdqbfJ30Ch1UUkvHZTT4L4P2eIu0ieMZxlsqTrX/
	 l1l6DxlVJvGNJJIfF2wKYQp2tad26MKarObPq7QmPmW1ZciAx6TtunvUYgRHf6w4iwUtE
	 PG9Y+kFnbKr6gUXTEKWQ66Q68xGdAZZuZGA5RQtD/EQcnf78diN7uhP9cIUPy4OzOIR/Z
	 E/TtGug3zVxq4ZfchyFMjjBogKHpE88pU1w2DKcZbicd9wG+Fx6WrAv1ro4Cae1le6GfO
	 /R0/r0HiM118PK5TgyH1QQu9JimxDTzE9g3MyB0YChgbyr/KO7UmyJcw/je/qwcTPfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z+hBF5mNpOdBgb50R8y6fpF+CSAuF++I2diOqJPBnDg=;
	b=vRBdzKvdkbfdikdpijem1gLEvdRW5taBx9T6vFTZHPokLrHvSovzHRETT7S7cnFNVPJf
	 5qN+gKlxqlpyH5fIq1kjPBfoXSv6Hk4dEGEAtRjxjuwUHGEB3trWCPiLvrhEzOe9It+1J
	 bBDS7Uu8X5EJRjHSKmh6jfsmhB/b98J/1ZGIVTgSS+YVLgCDDeCjlO3x9QjSIsuoJi29V
	 t//MSnh8bFRWJIdLGiEhaFdSTgulOfydFcNynu3uOs8VDN9vCed2C+lwCvgWnTLG5v+Wg
	 3CeAUIQwlU5nv6AiF78O/AoBDGTkpr9yTcFVm5eMNYGEsG8J9fUnMYtH593rHv/8bxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n0y4z9HQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7AB606A6BD;
	Thu, 10 Dec 2026 14:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n0y4z9HQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721A31F00AC9;
	Thu, 10 Dec 2026 14:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912519;
	bh=Z+hBF5mNpOdBgb50R8y6fpF+CSAuF++I2diOqJPBnDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n0y4z9HQqYcaWOosPCafVKeY0kaQv/8xeObPacCrVdcVyGNMDM8+pQ0SGM/0UY357
	 AMq61+UvNl3phcxmdjLKC9gsh+cZDGQVDpBq5Xbs93Ypz/IskFFjhjpUH4KKRD4Vvv
	 eig5qdgjZwN9mBol5LxN2rAtbjEreGf4FMI9Sl5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 313/588] lib/buildid: Check the offset before __kernel_read()
Date: Thu, 10 Dec 2026 14:36:25 +0100
Message-ID: <20261210134040.066778882@linuxfoundation.org>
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



