Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913841;
	b=nPO+PyKyssOsgUwnmzsJgEzh+TBOrEPes+UP8IlnEVgdIl/QWtnhqCBjfHhlncYddaDA
	 zufb8hCfg2HLIfBTewleAbbEzsfcgw5m2aDc+HHYmTajG5YmenAWvQxeKOkYI01sjN4RY
	 AMjlQWPnZ6bc+rm93MEWmUwo3bsd6H4xineliSh9Tz3sK0o3bDnkMsS8F6tjz6WmcomXe
	 Cer8d2glRIVDdN+SgHmOGzQ5Iqru1LpWPMAroB0BK/JRzUG0zY8CXjAXpvVhUa5biBlLb
	 m5ZJiZ4cAI6VaQjZLiUakaWTe1L+OZ40gqUlTUFtx3LPY+ukmIg8A+l6Sv4A3Z9vwdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WSCXzlRMBsKYulZVx+0Qr2AHfNXQk45fCSrFrzIJ8Cw=;
	b=2BAIJTQYJnXiCOHy6u0GJ2xTgXTtDpbAki5foctgm+6QddAuDyz94prjUFkrCfNWpaLn
	 a/NsXvJ3hpfi5F4IfyU92fj7eMqG9ehq8Vhfo+dago7H0K3jjWxOeX90BVjr22zY2+W0u
	 MBFR9cXa8Wt9/rST1eDS1FmNnhAPJvKH2Aq7gwfHPzqsyMsnzNnq6cuiA6lw8AAZl2li1
	 Ye27hFuItxwco/MJs+ULDJB/IS1Q7wMYC76Ro7ydE3S9dIs/NMousAeTE3TD+d7WjU8GW
	 FfyH1RoV8klV9jL+ZYbGhu0IwsBNqr9Mi1nSirmd1s10FJgew0wmpMFh+5KpFMlfGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T8ZtM8Fq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7542606A31A;
	Thu, 10 Dec 2026 14:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T8ZtM8Fq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198F21F0092B;
	Thu, 10 Dec 2026 14:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913841;
	bh=WSCXzlRMBsKYulZVx+0Qr2AHfNXQk45fCSrFrzIJ8Cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T8ZtM8FqQZ7gCLtcvB/NZRKq7GMOlHv07P1/fkROxL9k6eTzUtnkkhAwooX9e9BBn
	 A18NqVG2rIz214nvJeH/Rh0X82mpo5ZtDfN67eXlDPSf0IMlMR7JvqUNJa9wBpdQmW
	 frfm3atFY4PKneTdV7fNMlLbGpsHuUKa/ObPlpMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Maxime Ripard <mripard@kernel.org>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 053/592] drm/managed: Add DRM-managed alloc_ordered_workqueue
Date: Thu, 10 Dec 2026 14:32:04 +0100
Message-ID: <20261210134033.698423505@linuxfoundation.org>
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

From: Louis Chauvet <louis.chauvet@bootlin.com>

[ Upstream commit c367b772e6d89d8c7b560c7df7e3803ce6b8bcea ]

Add drmm_alloc_ordered_workqueue(), a helper that provides managed ordered
workqueue cleanup. The workqueue will be destroyed with the final
reference of the DRM device.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Maxime Ripard <mripard@kernel.org>
Link: https://patchwork.freedesktop.org/patch/msgid/20250116-google-vkms-managed-v9-3-3e4ae1bd05a0@bootlin.com
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_managed.c |  8 ++++++++
 include/drm/drm_managed.h     | 12 ++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/drm_managed.c b/drivers/gpu/drm/drm_managed.c
index 79ce86a5bd67a..cc4c463daae7c 100644
--- a/drivers/gpu/drm/drm_managed.c
+++ b/drivers/gpu/drm/drm_managed.c
@@ -310,3 +310,11 @@ void __drmm_mutex_release(struct drm_device *dev, void *res)
 	mutex_destroy(lock);
 }
 EXPORT_SYMBOL(__drmm_mutex_release);
+
+void __drmm_workqueue_release(struct drm_device *device, void *res)
+{
+	struct workqueue_struct *wq = res;
+
+	destroy_workqueue(wq);
+}
+EXPORT_SYMBOL(__drmm_workqueue_release);
diff --git a/include/drm/drm_managed.h b/include/drm/drm_managed.h
index f547b09ca0239..53017cc609ac6 100644
--- a/include/drm/drm_managed.h
+++ b/include/drm/drm_managed.h
@@ -127,4 +127,16 @@ void __drmm_mutex_release(struct drm_device *dev, void *res);
 	drmm_add_action_or_reset(dev, __drmm_mutex_release, lock);	     \
 })									     \
 
+void __drmm_workqueue_release(struct drm_device *device, void *wq);
+
+#define drmm_alloc_ordered_workqueue(dev, fmt, flags, args...)					\
+	({											\
+		struct workqueue_struct *wq = alloc_ordered_workqueue(fmt, flags, ##args);	\
+		wq ? ({										\
+			int ret = drmm_add_action_or_reset(dev, __drmm_workqueue_release, wq);	\
+			ret ? ERR_PTR(ret) : wq;						\
+		}) :										\
+			wq;									\
+	})
+
 #endif
-- 
2.53.0



