Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917136;
	b=ccZfPfl4R2Fw2+Cm8oERBTyFu0BUBmmPCyEsxd1XcyHqX4VtUdpIBse4QadhYDH+JXPM
	 0j4E7wicRYIUk45eik92VbK06CcK7ILWl6U9BJRpNWz/62TP5gePWOZw2ra8LN0Xzn66Y
	 Vuh80yLR1FRu9enughn0SzoaXx8kitnMwm1k304EmiSe7SSi9QURnFFz7DlmkdY2EHaK/
	 QPoUGWqZr+L0dR6RPmOnr41//d0Wn43vhUY0o0U19BslxAiwCP4pz2aQet8ItgNJVFhbw
	 8Fr/whyZwrSJ4BI6wwDgHe3KPVjMf+NSjgIxF+xjgX/uy9ohz7X+nvwVCRzMG5aWGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YA19bIpn35d2HeBTBQbbqRIhx7v//EVcgOWW8/170Yo=;
	b=vLQ74l1+WI3g2n8fOD/WKGBUXr3UI0SDJlTqNHdj9cqcWCrv6f5TA3FsgTCfTpQ8ueRX
	 +nmUH3Vvrs5XMZSb0YTfl3OepVTm5mJVzwAdqIMSgaioPV3ivsaCvKlGr4HaG8rXcBzkY
	 Ys/+4ndKeEHzj5Iqsz4JwH1gPhuT+Ls/HmyI+JUkzKCIfYWO1J/gp6Z2D5BfK/itvOQ0b
	 uSqYqzQRdpeakbdvM3oXhnN2X6GgWvmJg29Kvi+O7ycCo+vs4GzLvhA4ZPvuXcFAaGCvp
	 weeUo68a3nZhb6MdZMqktOp8OwVY45WbJjvf9DysIxpM7HEqOIJyhGwqmtHTVF6RwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WglZJOOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902C0606A687;
	Thu, 10 Dec 2026 15:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WglZJOOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF3E1F00A24;
	Thu, 10 Dec 2026 15:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917136;
	bh=YA19bIpn35d2HeBTBQbbqRIhx7v//EVcgOWW8/170Yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WglZJOObumHtlt6MZ4gVydXyyG1pSILfk25tszRNohJCv2ixMUXNlAvndgmZVNc3G
	 N9XgN7KjUgxDgwtERId3V568f6ju5tWTgGe6lhiPjiMs8sfUYMqLKv3N/F9UkEHNiW
	 bcltEILgAgf8hVyLFUzcIAt6hMKU4e7MVGGBciAA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 123/443] tools/virtio/virtio-trace: fix swapped read/write label in path error
Date: Thu, 10 Dec 2026 14:35:26 +0100
Message-ID: <20261210134023.297314732@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index cdfe77c2b4c8f..9c1cc56f509a7 100644
--- a/tools/virtio/virtio-trace/trace-agent.c
+++ b/tools/virtio/virtio-trace/trace-agent.c
@@ -126,7 +126,7 @@ static const char *make_path(int cpu_num, bool this_is_write_path)
 
 	if (ret <= 0) {
 		pr_err("Failed to generate %s path(CPU#%d):%d\n",
-			this_is_write_path ? "read" : "write", cpu_num, ret);
+			this_is_write_path ? "write" : "read", cpu_num, ret);
 		goto error;
 	}
 
-- 
2.53.0



