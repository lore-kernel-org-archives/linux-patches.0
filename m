Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912063;
	b=dUVBa/JiuXKJu7Eu0Mcesot+EKfwaVlvLq5tr9hWozbZRuTzunQ+BCx0ShLmcJu0GPJD
	 N/o340VoxvCbYOH8rThOU8qmOU58Kf9EiZ2JvEMH48T/JG+S2sEg7qnS42vKj0yFb1u9C
	 MLLKNQOWXqrHy7i9dI+Tq57jBXaEJ/oGxZStUPsUDdS5lbGNt7EUx96fNIJHbvllCofVk
	 6t0XlzpWePqlbgEwR7baWnk75cDqevTGIkvbAsIg+bUCGvhvCWcBzRREgwp7GXxQ55uYU
	 uhYkuLVAYdycXyQSFEeGUtlMzNQrQgUfqN70rFsvX18+VgwzFXs9vHsvu/i9tX9woWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aiFB8drpeMfyNLhb315kRnbeMYXc5azYRIKHSvzerjU=;
	b=J4zawQs5Zr5YMujM2iJXWTnk1LgU+37cRitUZdWiLCBaguJdHSRDreb9VS5RFU4O0+jz
	 51R7iZLrCCsTHPNuQfB9CoYzfu7A18Cf8cetFxifYIzoUsKR6rSGdVA2phwXw+7dWpBtj
	 7WNFJ5Baoek7PWZ56VzqW0yDubAy6DWvtDaaiTyiRHk7RaIXzf1pI9a5KGE9PX7NOlHqx
	 jdkIrkNfhxaMM72puo6eqOXCWa6HeYcxUnxbwke71fr3B5F0pJbPTWwPHIsKWNEEL/uT2
	 JE5tsanputv47RmDi4xnlh2ECpzGiUB+4foLjar6fmnwPRoEsFONm3HGiBKPsTPoC5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m8Mqk560;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69C9606A325;
	Thu, 10 Dec 2026 14:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m8Mqk560
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154101F00A04;
	Thu, 10 Dec 2026 14:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912063;
	bh=aiFB8drpeMfyNLhb315kRnbeMYXc5azYRIKHSvzerjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m8Mqk560hBMnkbM+1VeDt/E82rXXi6VkBBUxx0YvByo9Tw8uj9tpH9igdodb2iU2X
	 QE2EbGWWn2XNpRNev62l0L2U9iFV4WH7bHdGYVDEoZuB6GHdncHi/T06r/SH3KLC0P
	 PZzhiR6Pvkf6lU/8Pk043clXyhH2ctr+0lnJuThY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 144/588] tools/virtio/virtio-trace: fix swapped read/write label in path error
Date: Thu, 10 Dec 2026 14:33:36 +0100
Message-ID: <20261210134035.790680866@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 2d1f56e5868d5d7c9cb804fa54eef4b580024599 ]

make_path() builds the path whose direction is given by
this_is_write_path, but the pr_err() labels it with the opposite
direction: "read" when building the write path and "write" when
building the read path, pointing the user at the wrong side when
path generation fails. This is a cosmetic fix: only the error
message text is wrong, the path construction logic is unaffected.

Swap the literals so the message matches the attempted path.

Fixes: 108fc82596e3 ("tools: Add guest trace agent as a user tool")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261104081903.1834-1-gubin@cmss.chinamobile.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/virtio/virtio-trace/trace-agent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/virtio/virtio-trace/trace-agent.c b/tools/virtio/virtio-trace/trace-agent.c
index 7e2d9bbf0b843..555521fc8bfd8 100644
--- a/tools/virtio/virtio-trace/trace-agent.c
+++ b/tools/virtio/virtio-trace/trace-agent.c
@@ -130,7 +130,7 @@ static const char *make_path(int cpu_num, bool this_is_write_path)
 
 	if (ret <= 0) {
 		pr_err("Failed to generate %s path(CPU#%d):%d\n",
-			this_is_write_path ? "read" : "write", cpu_num, ret);
+			this_is_write_path ? "write" : "read", cpu_num, ret);
 		goto error;
 	}
 
-- 
2.53.0



