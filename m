Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433150;
	b=cIeQXbN5l0Jd9k77r8naQBB0z/xlvtzWtm2umM0wk0gJw9LqDkY2S7ZJEj88+XW3GD5x
	 1Df2REjhDHxDfnCWmETQohoV73MXyyElM4TpInje4HgX2kEtiiyvrZ2qb2Xu5ooR+0eQc
	 PDK8HMxXDDTFmL2K8rmgwgMHeO4dz5TF9z/q+gUtwKKD/G8Xfsd4MmeU5qFk5HSfgSq3h
	 XyCf1uuQNEWeHSbw4REG7FdFK5a+M0WrtJ6mqjdWEHw5hrTayXJy6/IypcbFK2itGtRvk
	 azrGqJT015NbcN6dQ+FVgC+ISHA/66ECb8BUXTPgQcON9QTP8arXatUTZ5Qw49HLXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpN65PrECkVAY807ZuNlhowiBJaLWbTj9SPXDqWfqfc=;
	b=2q6AvnFzNjS7HuNWSyiyKLbWacLBs+qeLN6Qlo+yUsUZmYTAjyHMvwV0h+vSC0FCsw42
	 XPUeTGxusnvUk+CNpRTjhpOqlOf8J5bp60Ri81r8y4RE7zXh7fhR43Uhufgl2azD62syB
	 9vmbdHPj4+Fv7pwOL9nEOZj8OZDVFN0dG2VvlDLs1j3I26tjUP9pOTCUiEV9BINZPjVHq
	 9oA7IFdGzclxBYQtETmePLfEzPZr5ctg1YFSiYGsh80uYFJLBAjyYazSL59J4Lb4/M/FE
	 eC5GA74dR75o5GivjdTgC80wiciiIA51F4xqQ7X6G0c5U0DJx8a9cESMItqpzt/Tr7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=USktE3ch;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6B0606A326;
	Wed, 16 Dec 2026 14:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=USktE3ch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1911F01567;
	Wed, 16 Dec 2026 14:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433150;
	bh=TpN65PrECkVAY807ZuNlhowiBJaLWbTj9SPXDqWfqfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=USktE3chRdzyx3+Q1U9JsqSGHPTMROtC+uHYxWhWFLDnZhOOW5+B0gSQ+sleH/HIC
	 /bJrc1y8xN3qfZQB9K2y1XWgEiLe9Y//NYTA79U5aj0bDHy5zuNNkY45RHfQ7v++2Q
	 CircW6QRu4ClN5a2wTRslI+wlWJkyJUMeQuwcyuU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xaver Hugl <xaver.hugl@kde.org>,
	Melissa Wen <mwen@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0102/1124] drm/atomic: reject colorop property changes in async flips
Date: Wed, 16 Dec 2026 15:37:23 +0100
Message-ID: <20261216145345.180175285@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Melissa Wen <mwen@igalia.com>

[ Upstream commit f07e7628efe815fb7e4b17eeb3f0f00b7abeafd4 ]

Commit 0e26cc72c71c ("drm: Refuse to async flip with atomic prop
changes") only allows async flip with plane's framebuffer and a few
related plane property changes and don't include color management
properties.

Apply the same rule to colorops: accept a value that matches the current
state, so userspace can keep resubmitting its whole color pipeline with
every flip, and reject any change with -EINVAL.

Fixes: cfc27680ee20 ("drm/colorop: Introduce new drm_colorop mode object")
Reviewed-by: Xaver Hugl <xaver.hugl@kde.org>
Signed-off-by: Melissa Wen <mwen@igalia.com>
Link: https://patch.msgid.link/20261124183532.1335786-1-mwen@igalia.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_atomic_uapi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atomic_uapi.c
index 68d59e17ffc2d..5f5feddd55bb7 100644
--- a/drivers/gpu/drm/drm_atomic_uapi.c
+++ b/drivers/gpu/drm/drm_atomic_uapi.c
@@ -1315,6 +1315,14 @@ int drm_atomic_set_property(struct drm_atomic_commit *state,
 			break;
 		}
 
+		if (async_flip) {
+			/* no-op changes are always allowed */
+			ret = drm_atomic_colorop_get_property(colorop, colorop_state,
+							      prop, &old_val);
+			ret = drm_atomic_check_prop_changes(ret, old_val, prop_value, prop);
+			break;
+		}
+
 		ret = drm_atomic_colorop_set_property(colorop, colorop_state,
 						      file_priv, prop, prop_value,
 						      &replaced);
-- 
2.53.0



