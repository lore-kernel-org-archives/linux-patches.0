Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916338;
	b=XdxAOba3+uAlQu5MCJJYYZHt7ZwWWyHJ79yRMgFiEBWF+vIQ1VEEpH4H0/mf0PomzRVG
	 skzVMFB8dMgKMwRNMGMvfKf9tXXrjbKIO8Yru+//sZi96k57GFtc3u7+T1FU2SdWSfYWc
	 bAe/TcUeYfZbyXk445n+gcvdu27vphNTpp3UKSvEGFPlZKpTkhT4AT858C55UeTsVVKYQ
	 SdnWTU4/g8wi8NjtT9//TlG/fO4a5e+mqIgNIlKfbooq6uthaM4cQc7JcpZ/vEWlflOAP
	 Purzx+AUlvwE8nnYNg6UZTjPB+0yemj0+qFdWjo9d1Qmj8eHGqSrxqp4+SgIgYGppMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HpAsFsjWzSkbr78JjPE9XYCAvA8a7T8DBQv87G1RGiU=;
	b=1pXgbnb/GeY6HZIubxLL60D9IBDbiQyD0o05FASJ2qtw/bKZss9K/UVw6xLSJsL4NEuE
	 on9ZNx0UnYhsjuid//ulhtHOKCdZFYI9ksvJUExMqbaavFyTCl71RQpykZxHuKKnmOL4b
	 SkhlBH0Th5pmAw62rLfOOYfM+/uEJmRtkFfAUci2MbWB/OH5ytIWojralv63Vg8WMDsXs
	 zFRRVGtMuSvFaiFhmKqSBJ9oxqq6XA4zpDiG2pemse3FUOlpCufpluT7B3rt8TPzTMWse
	 ahW7S0c6FR74iOxbwlo0dIulPPNK87igSgaNZRKB2ZD3rhPnpoqVsK4imLfMLfvJd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IxKc5hkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328E6606A31A;
	Thu, 10 Dec 2026 15:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IxKc5hkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 863221F0092B;
	Thu, 10 Dec 2026 15:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916338;
	bh=HpAsFsjWzSkbr78JjPE9XYCAvA8a7T8DBQv87G1RGiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IxKc5hkVgHqEXHrqOrvRLTvljx5VrT4Kgo01VUqZXteNQmJtj7aYqGZqFkT+TjMAf
	 VOVhvNAZ/eM/YNN7RctuQj2iDVVsXGibZH8noZhS6BFdlt24aKlOu/IefOzkUeH2Iy
	 mgEWMyizYVzDfFFxboLxPp38jM9gOtcgXyMNt0qA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 340/502] Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
Date: Thu, 10 Dec 2026 14:38:08 +0100
Message-ID: <20261210134032.190109113@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 8984b72f9508b2d03c58a82d73881b5e1e5f5bc4 ]

hci_disable_ext_adv_instance_sync() calls hci_find_adv_instance() and
dereferences the instance without hdev->lock, racing with the removal of
the instance. Look the instance up under the lock and only use the values
copied while it is held.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-a364929c-cd00-492a-a83c-5425d042b09f
Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Used the instance number directly in place of adv->handle, so only adv->enabled is copied under hdev->lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 5164830e79527..8d39059e886e7 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1256,13 +1256,19 @@ static int hci_disable_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	/* If request specifies an instance that doesn't exist, fail */
 	if (instance > 0) {
 		struct adv_info *adv;
+		bool enabled = false;
 
+		hci_dev_lock(hdev);
 		adv = hci_find_adv_instance(hdev, instance);
+		if (adv)
+			enabled = adv->enabled;
+		hci_dev_unlock(hdev);
+
 		if (!adv)
 			return -EINVAL;
 
 		/* If not enabled there is nothing to do */
-		if (!adv->enabled)
+		if (!enabled)
 			return 0;
 	}
 
-- 
2.53.0



