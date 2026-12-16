Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433867;
	b=wdmRtELwuybJKWsqzwEgQYykFfY5br4yaFtsMvONIi1fmImxLo07XhLMN8oX0HgfEIC6
	 7GGV9pma8a55WWijg5cJXVpKPWW34e8vHFeIMrNKK4a4r/xycn8MR1oXJdq3fyrz4TqNH
	 lLy9CMlr8KeJn84UvbiFsKuZg68fxWCVg1Q8dqLq68poW6SCzFW0ulXZlkcLMUMLGtr7R
	 qGQnsDyEsBEsx+Ev5p/zePgt5eGfGu4xgTk5byF9yOuJLAqXh1S5Ax3EaE+/u1Emwocva
	 scJqYPVtDLKT+5BwTILYzzODA3TpbFFmtO3R82CcRIiXVdMVfKif6d1Zipu47cr7RfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gb5xmzBNGGn9A3DDlJDx1a9cZUIEDKvyksgavNjtvZc=;
	b=KDlmvlMscW7rCP0awu6XtbWLLmheRmWRfs5To8j+FqiRtH0YOeX08vNP+LG+xBpj9sSd
	 d4cgPCZNZ4fLOfOehS87baXTQG587g9UqoEUYZk47nnL4gXw6OTwx6y062vbIW9f9taxR
	 O6j6fw+Ph//oNuN6WP0RZ3aDT8Q44O/Auvbr4eLB6pjsXx8LVeLw9olcPsXtD0PeViWy2
	 qdtr8NdTYU5jYBtvveLQiztWL9QPI3bYrigH3GwRseXsGjTwKBOrp1KE7MFr8Hi/IV9BC
	 5R3QxjB2XlF56GejvcqyT3lDtWtH0JfO9Pa2Zx1P3fhoDWuEMIL8SE47SK42eHLJcMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vZMgxO9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63D2606A327;
	Wed, 16 Dec 2026 15:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vZMgxO9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDCD1F00936;
	Wed, 16 Dec 2026 15:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433867;
	bh=gb5xmzBNGGn9A3DDlJDx1a9cZUIEDKvyksgavNjtvZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vZMgxO9hWdNXqq9lN+CYkr5A/Ila8VD+mqZzz7wlTmkObzF0anLPhJHAOX/nwz+4b
	 u9j/GuU0SiJT9+zWvIwShMV9+JEsNrK+5D0frbWK1GU+GLSV40vRwYfjY/cRb7zgDp
	 Rr5X8GyUj6+q956tb7UZcT7vlSz33jCcqtdlmsBw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Arvind Yadav <arvind.yadav@intel.com>,
	Tejas Upadhyay <tejas.upadhyay@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0349/1124] drm/xe/irq: Always free requested IRQs on uninstall
Date: Wed, 16 Dec 2026 15:41:30 +0100
Message-ID: <20261216145351.173492362@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Arvind Yadav <arvind.yadav@intel.com>

[ Upstream commit 388cdd4571edff6942e7c794540b347b4c04ec2c ]

xe_irq_suspend() clears irq.enabled after disabling and synchronizing the
interrupts. irq_uninstall() currently returns when that flag is clear, so
a suspended device can skip free_irq() during teardown.

The managed uninstall action is registered only after the IRQ request
succeeds. Reset the interrupt registers only when interrupts are still
enabled, but always free the requested IRQs.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
Link: https://patch.msgid.link/20261020040211.496778-1-arvind.yadav@intel.com
Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
(cherry picked from commit 54dcaa48768b6e7761692f0fa10284d6b13636d1)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_irq.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index b394c8edf89c9..f3964c6eca17c 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -786,10 +786,8 @@ static void irq_uninstall(void *arg)
 {
 	struct xe_device *xe = arg;
 
-	if (!atomic_xchg(&xe->irq.enabled, 0))
-		return;
-
-	xe_irq_reset(xe);
+	if (atomic_xchg(&xe->irq.enabled, 0))
+		xe_irq_reset(xe);
 
 	if (xe_device_has_msix(xe))
 		xe_irq_msix_free(xe);
-- 
2.53.0



