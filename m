Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382912;
	b=rifc8ITXlRLYqmKUlsHdom3rnVlqTbHDSsb61JR+NYqEMRn80t642BkTBat2YbNPqBz6
	 iGC9B83MI/DD84DQbuSZ+p7FTePJBFufUgMdru4o5FE37M3DZXf4phr3R2evZgKm9R/sj
	 7pEgAsTOzEbo432EwmuG+q3JgDKR8HreONJy5vl+0mVP13bUTAQU3qNu/Y7sD1TM5kM8P
	 2J1XNdN6R8gQXrlkM2ynbltV4bh834xx+9dBPtR0EbiJTMHKagg8Sfbu5goMijnZ3rbQU
	 QfIBTBXWxhIbz/ExYC3/opBsyxWFxqfO5dwU68GCdywwVytYeMwPU7JdnovOrRsEj7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AufBHciZlSjOTHFjgXclYOAE1EiBkS1Sg2F19+eZv7E=;
	b=XLC7j0dqr5kf21/69pimIoW0icglqcmdMTzzvbxfoyE7TaVm4POIQ3IMwLPYvj6LKlHE
	 RDTXESY6iq9xP9N0RXBEzJy9TrNdFTfwAj+wMNyQLVPru5IOXFg5kHA5awNL7soIqwgTY
	 sojgChxmAfwVyzT/ctv9ruKceX3GGJDDj8B0QXrhYmA7KSVMhBesdr8yfr1PD8wNw+xd6
	 yc9Pr21VN/Hv4l2kbjPaTvpoTQ4hp/Y0R4w23Y3D1DIN86DMOCnVms27PzApA4+cNCNrR
	 r6XU/KzMhG0KSCY7gn5sDnhGy3INC/06f10BUAGZG5A5EDf9m314f/n7wLX6eLUjWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=owLi9g8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7009C606A32D;
	Fri,  4 Dec 2026 11:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=owLi9g8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC72D1F000C2;
	Fri,  4 Dec 2026 11:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382912;
	bh=AufBHciZlSjOTHFjgXclYOAE1EiBkS1Sg2F19+eZv7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=owLi9g8ATt3++6/1qKuuzqO4XMWgs63Z4wv/sZP5c2fdPnZPhHFPV1XeFXPP81T/5
	 ikOxg0qhnDU03R1RlAmr9xiDvsYhv7NjM75c3WMdHo51xXVS7TpY7fGkh/GrWDEo0c
	 8ZyBNGnZeY6B9wtbZ5rLbmyBAbF6yhMwPmNb6kPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 647/703] drm/display: bridge-connector: attach the encoder to the created connector
Date: Fri,  4 Dec 2026 19:09:06 +0900
Message-ID: <20261204100645.000054886@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luca Ceresoli <luca.ceresoli@bootlin.com>

[ Upstream commit dcad6dd16e87a6dcc78ab05f64c704cec2809db9 ]

Currently all users of the bridge-connector must call
drm_connector_attach_encoder() immediately after a successful
drm_bridge_connector_init().

This is an unnecessary burden for users. Move the call to the end of
drm_bridge_connector_init() so all callers can be simplified.

Update documentation accordingly, rewording a bit the whole paragraph which
would otherwise become poorly readable due to the growing list of actions.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Link: https://patch.msgid.link/20260423-drm-bridge-connector-attach_encoder-v2-1-2ae6ca69b390@bootlin.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index baacd21e7341f..e5dcb9ab7ff11 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -624,8 +624,11 @@ static const struct drm_connector_hdmi_cec_funcs drm_bridge_connector_hdmi_cec_f
  * @drm: the DRM device
  * @encoder: the encoder where the bridge chain starts
  *
- * Allocate, initialise and register a &drm_bridge_connector with the @drm
- * device. The connector is associated with a chain of bridges that starts at
+ * Create a new &drm_bridge_connector for the @drm device. The connector is
+ * allocated, initialised, registered with the @drm device and attached to
+ * @encoder.
+ *
+ * The connector is associated with a chain of bridges that starts at
  * the @encoder. All bridges in the chain shall report bridge operation flags
  * (&drm_bridge->ops) and bridge output type (&drm_bridge->type), and none of
  * them may create a DRM connector directly.
@@ -855,6 +858,10 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 	    IS_ENABLED(CONFIG_DRM_DISPLAY_HDCP_HELPER))
 		drm_connector_attach_content_protection_property(connector, true);
 
+	ret = drm_connector_attach_encoder(connector, encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
 	return connector;
 }
 EXPORT_SYMBOL_GPL(drm_bridge_connector_init);
-- 
2.53.0



