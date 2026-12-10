Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915798;
	b=q72B0/OLMrcoVK63i+0LgUKGL1+1s2FTCeJANOM1wmvN7BG5E3e4j3KykmNZJYdw13ka
	 FL6/+K5WeeBvCQxlEtDRNvUGv9IgQOu48eBqkbUzsEhnqmOGzVs2+WS4hnjrCTiSZcD2/
	 vP9z0vN5zXSTWelhWs4OwNWHB72m2NKFXHoeHLy6ikkN7RfgrcY4UbSr+4/eg+YC8XgSW
	 Se9PpJtM0CgNOGuTTlPKAdv83Vgl6+q28QbNCWV1G7qUPRJWzzY7vMiUrpjv7QhXxxlWG
	 jmMd30JGBdSwJEy8+pUqXCToyjjimLM14DDWm1qy0/8e3QzO6T5YD0ntSSeM0rFZ9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dSX3neh3igamnhc+GoB4hi1pISD5Gdjb6taWGK6xTPw=;
	b=mCWTEBaiRXLm5ot+BgvuwdVV0uw2tdQrWdJcKMI99RKXFtVkDGYQcWfFCSgie0n7vQuX
	 gwBiqQ2DDMAc4MoMFu/a1uTRv/71LBlMDO02QD7qBF479rgGRRLVrPIskyQ9u1smNxdoW
	 Vm+JWYeniwJg0zTk3p7QWa92mxYous1072/KF6os7wxsQ3pFZqCMR64sGKeoZLPAEzv0o
	 HgSQ48tqxMj3ZhCqD1LuA8Pdm6GSQ1oPO2R1FK2kgxD9+smyGnkd5D4iWD5DGam76hhR0
	 UjlQ13ZS1WmBhuvRkag01C43K7c2FZxRgODYlEoIBnupp9t6tEzkbvoeTxGzknQ3Hhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNHOeiwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02393606A325;
	Thu, 10 Dec 2026 15:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNHOeiwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5779D1F0092B;
	Thu, 10 Dec 2026 15:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915797;
	bh=dSX3neh3igamnhc+GoB4hi1pISD5Gdjb6taWGK6xTPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hNHOeiweCUPNgF2wILDqJ8vLKcSb6NtX6djdXAO7NUX6h3fqsHCsv3oc7RAMysstQ
	 38MuGpBDdY7nsv6Q2ihNp0L+crnbalVQfHIWaBh5BnTpf8fruwg/+7iWmU8z0zGsp1
	 7tVbmHZdGiToktOBS4i9TVCF/bVoYKMmho+7P0z4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 159/502] tools/virtio/virtio_test: advance next_reset by reset_n, not completed
Date: Thu, 10 Dec 2026 14:35:07 +0100
Message-ID: <20261210134027.422416534@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 028f54e6854a8..b8deca893f122 100644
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



