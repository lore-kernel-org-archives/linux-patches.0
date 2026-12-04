Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387016;
	b=AsL+pm5kbcHQtgkjQJ9e2nip+nDQCtrXllYxM1hXbaveOAIf5ctYNPEG6rFH5EUrMdWb
	 LFn6gLpNEL+WkFuqur9l7fuxPfA/CNfHKiOrgQqcR6zaWGYlFPFnFefjoCPk3kyjka+mz
	 NrHTF9ahPGPDLppVedqGQrRj4W19nMOxBJNbDexW3FRm2Q4vyDxnR4sgP/KvFgHP8niVf
	 eTU5PVP0qRxDG4pR5+PfrbXCXmkgGJ6pTP2MXwmAUxS6DUefXxOeJMK/sTq9CnIo34tiA
	 7DuZp0Y3/Lkgu+eqTROLO3uiSo0QnyZ1XOt0GG07ZNKhrxzUpze3aQMEfhwB+LWu44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HEgP6t2U3WS0hOZfIoZj6AnPhT+jHjMAD2sCeTSA/nU=;
	b=QVPuJBcJTErqH/2NPlQFcIUDOnF7ul8kod5TeIyYw3iAor2XsGkhYiWXVO8cV2MeNH03
	 pLOSCvYTgL8uTSMLrtST2NewmF/6Mue/L1REwIbqe7xxidNhKBOGFl10v/oKlKi+/D6J3
	 T3heVX9vRkJPUF+uGDQWRQY1EMRV6H5M22ewYTnJKyqyExyG3BCyav9WBUwVCWUyazmmQ
	 nuE4riB1tStvOeKmlSuchbZ4Ke2Q1se1Y+9yAWUc7DUpO5huaQLcl8P7VlYeBYo8MNasT
	 +z6xVGLACz33gb55gbpP0+Yx7O38dMaMMYkUffVJQMr0bOa0IyvMS4WCrmP4GBXprwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="yF/dCP8t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79B2606A33C;
	Fri,  4 Dec 2026 12:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yF/dCP8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405E91F000CE;
	Fri,  4 Dec 2026 12:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387016;
	bh=HEgP6t2U3WS0hOZfIoZj6AnPhT+jHjMAD2sCeTSA/nU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yF/dCP8tYi6AvSd0rZTaDkLoiDExHc7G1/6u1YouHHdSjM3sRRh8VLczEi5sLKNvC
	 7wCo1ZG3OaTY8Psme1V005kQ9lbAUB2k9fTKI0gQYnVR7LzgKSnV2m+5tJkPic8D2O
	 dHLHv1ECZaTE++ywZyI90spq3lvjME8iTU3vhxBY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0097/1059] vhost: reject backend enable without a kick file
Date: Fri,  4 Dec 2026 18:53:48 +0900
Message-ID: <20261204100646.629125564@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit 509f6bd229e94fc39506e01be692c4aa22338b49 ]

Enabling a backend without VHOST_SET_VRING_KICK dereferences a NULL
vq->kick in vhost_poll_start(). Reject the request with -EINVAL.

Fixes: 264ee5aa81ec ("tools/virtio: Add --reset")
Assisted-by: OpenAI-Codex:GPT-5.6
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261011-fix-null-pointer-in-vhost_test_set_backend-v1-1-60b2f12d64c6@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/test.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/test.c b/drivers/vhost/test.c
index bc8e7fb1e6357..7518df9f94c53 100644
--- a/drivers/vhost/test.c
+++ b/drivers/vhost/test.c
@@ -281,6 +281,10 @@ static long vhost_test_set_backend(struct vhost_test *n, unsigned index, int fd)
 		r = -EFAULT;
 		goto err_vq;
 	}
+	if (enable && !vq->kick) {
+		r = -EINVAL;
+		goto err_vq;
+	}
 	if (!enable) {
 		vhost_poll_stop(&vq->poll);
 		backend = vhost_vq_get_backend(vq);
-- 
2.53.0



