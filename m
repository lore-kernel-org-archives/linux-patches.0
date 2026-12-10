Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910683;
	b=wdZCXX6ugDKQAQ2ZY4ExMAV0F05C+KNzK3ZXMWFlXOa0nd/iCkkNxcLakqeSj4REgSzt
	 8uxC9qMpW7ES/AXm0zY2PjAm9BltwtCcRyiPD4ms/fREt0LD1FW7yDvZ+6S1uRX3owxE/
	 j+3+cGVl3uouyNicmxbxp1mgKnRi86iKLssPk7GN0QlYefc+Kpuc5abs555128fdzzcKe
	 WiFdnIFVuKHpNHtHJ9dlGC08YuLFCXof/xk4771hOwBS2iL+tOd4lvPFxTb0FA1fZgdoj
	 O+4IqYGV5rbvQn0EHPf2vUkSqxP/AFJVKRhTBE4ER1T5bRQRakj+SH89Dvk8RWncyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NYdhAQrLrEtuDQRmqDQGv0JhmyxYC2+FRdL05zRxEjI=;
	b=RWew8esQH2CMPMjoFkTPHKpF/kZxhtGvcZ1jCGxdaFi7RsgNec0FrDOJTVKpU96dlIFg
	 TF8WEjX/p2F1AGIN98uHyI1Tng54IZGxINSGHJRNRXT+tie49X1m9UnHOPhbbuWSYd/GZ
	 8nTgDgB6bhzZAaRvp/kt/jzcSuBdLUvW/GZRP1e4HoWXpWy4vqu41j8bu6nyvekZPYgSd
	 m9SjYIzOLlkL95zd2oCR58BXasjOBqfZlhjeSF4nXCrCPHlCpvuGYaFm/Ligx/1DGhW5u
	 VoSQzKAICBm2HGnRpvmGrZ6+9F1WCFnTWtH4N4yji+/WV/GX5Z2tpQAoi/VLmFbUDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HW3gwooR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3B8606A31A;
	Thu, 10 Dec 2026 13:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HW3gwooR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C941F00A17;
	Thu, 10 Dec 2026 13:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910683;
	bh=NYdhAQrLrEtuDQRmqDQGv0JhmyxYC2+FRdL05zRxEjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HW3gwooRoU4b1qOXAa2t6YIgdpN5lb+p7rmCHPhCQIpyu7wrTlmp9tdwjpgpxCPSr
	 OQBQYeOykUXliYTPWzrMZSqD9LnOS8iqBdTm8y/2Clc/k7B04kFDYuvNW9wGsjMbE1
	 GhNAxQaQPHj+T7o+G9fFGTPntA0KzKvYzDo4mQNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 161/509] tools/virtio/virtio-trace: fix swapped read/write label in path error
Date: Thu, 10 Dec 2026 14:35:08 +0100
Message-ID: <20261210134027.631086693@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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



