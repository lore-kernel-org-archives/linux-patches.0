Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915795;
	b=2u6IMWDb3H/1yGOc2guDFA2zAd0GvncDvjk27EyyQB5QvLS1difWvcxHH/FvdAU/Y6Wg
	 TpcLog6Ugg5TVTznbsclhZ3A13BwzCKx3hvHCQabm5XKpuMO4i8ZWlYrrRNcSxWFPDAk8
	 hHDD/ASHsKlWYIX4Hg2M3oNxakaR1j6sK62D00tJlwXv/Oh3DkQKchj6AqeVWqo4Ov6vK
	 hcJpop+l5MBzG1jGtxTFQgVw9jeObTdDyNiS0BxPgG6sDzZa49U0LuP1Wdal8+Kxc1j13
	 XxNI1gnJcvfT3SOl4leNZY2GqARAq9cehOvpzqx8E0kw+Tc6vAxhNkS5wxMVDplNFYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zyD9h7UCw9GTEaTqcEt1oAOhwF7wlYMOzFp8pRW5tqw=;
	b=opc09xCD4U0/1HEHYrakIqFcDdHp3PuEk7B01hTytP4UWbm3Cs2OB6vGF87sT2zhn2dW
	 mDs6tLo94rnZvDhYXKD4uxPja0NbXnD7792WOZevVXqBD97IhZibW3I1HZ3UZxPDHBEau
	 lr1mngal/VuZqAXPxjr7q3bC5uML0u6o3FebSsqtHxjo3lwRTKov1sbbigkyi+FG/Ih48
	 VXN/iVQ6ew3Ke4Cs+l2Yr1BE0cCc4/cIDTQkamf1f69nulwJM+G/nQZSFSRpmUUrUzZzj
	 nHLyqaYeHc14tQftn/Aaa+XbCdBc+7qJn3/oTB0WmnJjNrunmNuy1W9Qe06Ln+JYYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vpKEgYUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FF7606A31D;
	Thu, 10 Dec 2026 15:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vpKEgYUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C7A1F0092B;
	Thu, 10 Dec 2026 15:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915795;
	bh=zyD9h7UCw9GTEaTqcEt1oAOhwF7wlYMOzFp8pRW5tqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vpKEgYUhuRvaQzf6K2Lcv1GpLEw9NK52fizW8DayB6TzXb7KopckOLVtBidNRNIkd
	 DuYoOWurxBhazSVoZhefkwwe6DhlDz3HUbUWmN8M1qOWll5ogSKtsTFnjaez7Kvpn3
	 vL+vi5gUWflTWk7LW0z7zL+veNEBQBENL8ZXGxdc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 158/502] tools/virtio/virtio-trace: fix swapped read/write label in path error
Date: Thu, 10 Dec 2026 14:35:06 +0100
Message-ID: <20261210134027.394989221@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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



