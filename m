Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438371;
	b=UPR/fZ90kFknCPS+7fJELZUZLePZoYEnWBah4veaUfbIhGU6D2gz2fV2TOaj0xKWZ5nd
	 ooJLI00GVOOCWPfLyDaYCoOVQVi6nSZ6Elf9mtydBq5zCXtg1t5+KXvfxWsd4HWlvz82Q
	 0kPsNxvw0kMmWmFIQ0hymVKTmELWdAWtcuySDIFK6jARaOmyNDUw3BGQHMeVK+8gssApi
	 KYZ5jM2CE0CisnAopCyZPrRef9wyJRle2nvxGrARzEDoVItJGyHzFuGhXwlgezzN9KHQE
	 kmnNotSxlZdOk1NgZEecKmX2kQBvC2i6E9lHlgxzGNAMLPk/IdyS77Bl7zAKqTb+WlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kdboMcx12l/po6hnt656Z3KUgScLpN6r/0bY64av5ls=;
	b=SYrp4MZ5daEuW49ORkGrRahrvBwYFWp9NuY6zknlE7HX9YkVkXDkkKTi+UVvJMeA17MD
	 5e9CHJmf0blK8Srcm5ukQj+1dbs3x40Gc2lv2iqUD9o1LTFrL9LOTMiJXng8eplNPCv13
	 UcD3d3pBbWtyzIEq/DRHudcDuPo7BdmeRgsxNvjNu/PwN4wzI4GHvRvaj+IC7wWXB0cQF
	 yZlAx6RkET0oid74EbXV+fX4nCoyDvIc1Dwqv3rD/IPiLC3jE9KVVkO3vKUu+sraDdhmB
	 Rm5xd0jjgl8cGna7lvlSCKOgQa4tWYVpTU3jRtpT0rG3BlMek1FFZLWZx6e8JgzyYQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="aIkKOM/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31D2606A31D;
	Wed, 16 Dec 2026 16:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aIkKOM/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B65C1F00936;
	Wed, 16 Dec 2026 16:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438371;
	bh=kdboMcx12l/po6hnt656Z3KUgScLpN6r/0bY64av5ls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aIkKOM/vypH/2fWBl+kpZaH9CA1vvadwgXLHoH+0KM8XxaC+56GfpfxYlj1GZZ3d1
	 I7fvamQVVdrSjCcDbFX82H2KPYyHc9lBFr0goW1beeBljei2THX1fslP6HviR7Wpzj
	 xBzllpJTvQr1ZQIVx+jJS+ZK1ndiDR31zwvA8KyE=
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
Subject: [PATCH 6.18 320/986] drm/xe/irq: Always free requested IRQs on uninstall
Date: Wed, 16 Dec 2026 15:42:59 +0100
Message-ID: <20261216145337.001090572@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index f49dfa208346f..c549c85da3443 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -733,10 +733,8 @@ static void irq_uninstall(void *arg)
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



