Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917139;
	b=s21BmJDw2mwmQZ796FJ1/ckHbfgz/+2hORsfgeS/nWMOw4xq1RHg7hOzExo0F9ne7d5G
	 SEggk2A0oqX6V5GhrNvPzD8+pmSg2+t8DEzVYihdLd7deU9WgNeRzDPRZaRs+akfFkQWb
	 DJ26S+DBSJvOe1INRhcGy99WgAaH8f+JhOewQotJ0oYM3Br6gQz7LRnp5CjSyuARcEoCq
	 yAXXW/J09SslzZyLD5DGGTTWsaI6I33N1sCCct1FJGIhFEN7+ja/toPeK/VaM+OWAOHql
	 FC8gWnFrDmRwFmfdupaJSslYIdQV5AsdKm8yduHLv4RnkEmY60huAGSEKHdeB7Kr3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MwfDmvv6sqiWnSh+dImhUdtb5z9ZvfVAR0pO212YCoc=;
	b=tVC/X+2AnnNomaj84PCszq3pVDY4rDANSV6US9kWzmQmbN05+D19QIbjZOk8QmOGDm4e
	 oi8lLYCU0T+erwLFJuKO9IYIO2CuZ8smtA+LL7HSiSSsGJFakHCDIZSt1e1LYedLp3FSW
	 CgvrxBkJPD6imn7ZDfszl6F/mN5SzoCxmerkYEVneO2A6TWnx7hgZ7wwqVoREIq5xPRmp
	 wrl88xtneZOGiojjibW7s3Ta6bjaGTI3v7UkdFu6rSjzABFJeCvPJ+mYFVukgxYZtFJc3
	 GCAULueCEKfX8MEbuSsFALoFW0RRPrFHmBOB1FYwIv0zFpIRDvADkD9o4WH4Nx9WGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b1gdFfhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D2A60A263E;
	Thu, 10 Dec 2026 15:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b1gdFfhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78C31F01559;
	Thu, 10 Dec 2026 15:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917139;
	bh=MwfDmvv6sqiWnSh+dImhUdtb5z9ZvfVAR0pO212YCoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b1gdFfhVK+V+g+A5+5OKtw0Q5OnaNyJYXxtFB86m+Ssap9Zl50WKavjqJ+BGf0ocF
	 GUpG5VFLBSNQyjcm7dSAFpNN13BS2WcXhtx7YOUacQ4hxYu8ESybNIX+PgdE8+Badx
	 d8ypJM7N5ZOYxP03nw5XBqs4xA1zYOcp62di4iCo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 124/443] tools/virtio/virtio_test: advance next_reset by reset_n, not completed
Date: Thu, 10 Dec 2026 14:35:27 +0100
Message-ID: <20261210134023.325397526@linuxfoundation.org>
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

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 8f5c79a95d007c7577201e1b6066f58770fe8f9a ]

run_test() arms the next device reset with

	while (completed > next_reset)
		next_reset += completed;

next_reset starts at reset_n, but each rearm advances the threshold by
the absolute completion count instead of the configured interval, so
the reset cadence stretches after every reset: with reset_n == 16 the
resets fire at completions 17, 34, 68, 136, ... instead of every 16
completions, and only a handful of resets happen over the whole run.

Advance next_reset by reset_n so resets stay evenly spaced, matching
the --reset=<n> option meaning.

Fixes: 264ee5aa81ec ("tools/virtio: Add --reset")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261105074741.2177-1-gubin@cmss.chinamobile.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/virtio/virtio_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/virtio/virtio_test.c b/tools/virtio/virtio_test.c
index 86a410ddcedde..6cb7d7c5ce577 100644
--- a/tools/virtio/virtio_test.c
+++ b/tools/virtio/virtio_test.c
@@ -250,7 +250,7 @@ static void run_test(struct vdev_info *dev, struct vq_info *vq,
 
 				started = completed;
 				while (completed > next_reset)
-					next_reset += completed;
+					next_reset += reset_n;
 			}
 		} while (r == 0);
 		if (completed == completed_before && started == started_before)
-- 
2.53.0



