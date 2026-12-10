Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917794;
	b=o0bA5Jm76u4BUpXlz/0sxGZt6AIW2S3yaEzujfg+kkJNYW/KODL6+5gjQ8itxf5F/lwj
	 liY0qJo5GDSBpDvEjkB1UWkQFnCQMm0YVvUDwZoDac7VIu48GwXCh2NCGwo5PqNFzeU1T
	 Okxl5ZdP7po0dBY0AeT1xB3vIX6dKPg+4NgLUpneqq5u1xexU2u6jUxxBV5dKyFm26X0N
	 rh3Mwnb1QnW33O1PFZBAUcf2Iis5ddeR/fngIL6CgBQeT/7lrXHu3bJKKcZLVte/m+tNJ
	 9GxbGXwmpY/PicaDRuqBBj0W+h2Cvb61qsmnKJa4XJzvaWgf6xSX559jnAHswHNqPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXxKAphEmDgNiheb2LitmeGmb9aU9Zifu6UaUyv4A48=;
	b=s0Od3NjcIfJAh+1wZ9R2W3mQZv+kFAAShyDQ2NViBanjbNzAe2tpFxXvd5cCWte4vZG4
	 3Vqn1D62i+5ZGNVrJiE99tUFjiRk9LXLsUkw6OC6ozFROt3Yt9bqUK6iXFbLeosgBE1QT
	 bgqfwNC2Jx8tpGpuHuH0fMEWHCR8aNWoUdFmY0/b7UTYA77hxeFMlqZZiDkGw498KIzHU
	 nX+3GvIu+TQZqcZmDffkK3xPB18IFyhDK1M+7Q3K8Dyw56uoAtUA0EvM+Xt3wNRJI6cS8
	 Ll/nuwQ8I8CndXqHgxKXvifiIUTJMB0wQYoPV8kZI/0gIXqHEX7droerRIaIeiIyhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y6fWD5rY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861FE606A31A;
	Thu, 10 Dec 2026 15:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y6fWD5rY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92971F0092B;
	Thu, 10 Dec 2026 15:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917794;
	bh=oXxKAphEmDgNiheb2LitmeGmb9aU9Zifu6UaUyv4A48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6fWD5rY9cNbp5wqrol/WwGNgHwLfxP8sWO+xR6XxOZaAWem5neUTI0nCiBIKemir
	 XRiK9rq6jU86t/EAbDWB6htULwzziSqrxRoRYw1C+2KJCKQzg0FAR4pSxNxgDudJQB
	 3eLZfrPI5Aax4HARpiOOqGsde2uHraz1GKYI4/ng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 317/443] net: dsa: b53: clear stale state when creating an ARL entry
Date: Thu, 10 Dec 2026 14:38:40 +0100
Message-ID: <20261210134028.536222761@linuxfoundation.org>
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

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit c6f0992ff6c2c138ffb1b64f406a66d42615770b ]

When an ARL lookup does not find the requested MAC and VID, b53_arl_read()
returns the first free bin index but leaves the entry populated with the
last bin examined. The multicast add path then ORs the requested port into
that unrelated entry's forwarding bitmap, potentially forwarding packets
to ports which are not members of the multicast group.

Clear the entry before creating a new one. Also return without writing
anything when deleting an entry which is not present, instead of writing
back stale bin contents. The return value for that case is unchanged (0).

Fixes: 5d65b64a3d97 ("net: dsa: b53: Add support for MDB")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 9890bc14ee662..d5bd8676fe70e 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1771,9 +1771,13 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 			addr, vid);
 		return is_valid ? ret : 0;
 	case -ENOENT:
+		if (!is_valid)
+			return 0;
+
 		/* We could not find a matching MAC, so reset to a new entry */
 		dev_dbg(dev->dev, "{%pM,%.4d} not found, using idx: %d\n",
 			addr, vid, idx);
+		memset(&ent, 0, sizeof(ent));
 		break;
 	default:
 		dev_dbg(dev->dev, "{%pM,%.4d} found, using idx: %d\n",
-- 
2.53.0



