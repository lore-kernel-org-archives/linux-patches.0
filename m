Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912556;
	b=IoPkMAFbnc76HMxeXRFPf7QNK3CEFol36TSv0SDfGOYz9G67g/ApdrDDlixcQx7f646R
	 VqCmSjGZXFhzJHwweTt0r5Rnrh1xZX9p67zFQEXy3+SK1FMFLMLASY9YpgvMP7WS/0smq
	 nlsZWHeG4pu40gqOdtmALzvFn1aKiplo/W+mYUyyjG4oYwqGBsCOMFeqLwtjCQ7IbEsO3
	 hegd/PVWL3M0MPsA2trw6Z1yaU+dLj1uPp1fB3jdnP9QswLsXKaOEls1oLQOJwyiYMfjA
	 bM0Jq1yR0N0vW4neZsretnkqvDqFcepV4jm1KgDliL+EqSnBQno1AS0Wf7Q9Z9VOvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LwfFU42hRWlSkXVuo0EMndOkHDhimRivKrLJEssSFUk=;
	b=hEuuTMMObWL4cbWAI+gbdwoWt51mpgZIvpwXCzPoBGkF/CB0T1cnciXIStSpYqpJax+o
	 xoczl2ySx0THihvcgexOwOnC/4BKcOIACX4KsTEwMhpycCz6HklbCL60O+TLAXVEjQ+G0
	 HJk8/WIT9SbP1X9UiWlK5V11MNvlkoeGZNG6d6Fy4vvSurbLWU4T6Bg6BfnFZywWrNb0H
	 F5KDKpaMK2twTx64qNtefKXwNZVUZ/keriMIYA+QAwyOrZULfQ3DoZUBsFm+APpa2OWQk
	 ux5ObqIdJyACRB1MzV1belAbx5RIGuA5bylOHEaz05x4YJQTY21fujmFMc8/VJ1QsZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZvcbNw2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A88606A31A;
	Thu, 10 Dec 2026 14:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZvcbNw2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8327D1F0092B;
	Thu, 10 Dec 2026 14:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912556;
	bh=LwfFU42hRWlSkXVuo0EMndOkHDhimRivKrLJEssSFUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZvcbNw2mExEpJ2bWM+PtndGDE4cubmtEz4/dydesz0FcxJ/SF2W5ZNuq8yhtp/h+s
	 ogfDuRyyrqjAlHb/41EMFmIqV8gJORRIhfBypchFXcyVFRCSFARN/NW663Dt1To/pB
	 jWKqSOcHsrRJ4cZWaKEg+2AGO2q5Sd3gGAi5d0K4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 348/588] drm/xe/pat: Return error from xe_pat_init_early() on unknown platform
Date: Thu, 10 Dec 2026 14:37:00 +0100
Message-ID: <20261210134040.922759618@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>

[ Upstream commit 7539edbca32d63ce309f5e29cb9d595b0959466a ]

xe_pat_init_early() currently only logs an error when the platform's
graphics version doesn't match any known PAT table, but continues
probing with an uninitialized pat.ops. This can lead to a NULL
pointer dereference later when pat.ops is used.

Change xe_pat_init_early() to return an int and propagate -ENODATA
to xe_device_probe() so the driver fails to load cleanly instead of
continuing in a broken state.

Fixes: 152d7f2db978 ("drm/xe/pat: Handle unicast vs MCR PAT registers")
Signed-off-by: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Link: https://patch.msgid.link/20261012122522.2307625-8-dnyaneshwar.bhadane@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
(cherry picked from commit e952337c3dbccf600ddae3bb1d38e996172ac8f8)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Dropped the new unconditional pat.ops assert and the entry_dump assert, and re-anchored the xe_device.c hunk because this tree lacks xe_uid_probe(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c |  4 +++-
 drivers/gpu/drm/xe/xe_pat.c    | 11 ++++++++++-
 drivers/gpu/drm/xe/xe_pat.h    |  4 +++-
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 21f7887bc1b2e..c88217bb003bc 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -803,7 +803,9 @@ int xe_device_probe(struct xe_device *xe)
 	int err;
 	u8 id;
 
-	xe_pat_init_early(xe);
+	err = xe_pat_init_early(xe);
+	if (err)
+		return err;
 
 	err = xe_sriov_init(xe);
 	if (err)
diff --git a/drivers/gpu/drm/xe/xe_pat.c b/drivers/gpu/drm/xe/xe_pat.c
index 9a321384b73da..7af3e4f62179a 100644
--- a/drivers/gpu/drm/xe/xe_pat.c
+++ b/drivers/gpu/drm/xe/xe_pat.c
@@ -381,7 +381,13 @@ static const struct xe_pat_ops xe2_pat_ops = {
 	.dump = xe2_dump,
 };
 
-void xe_pat_init_early(struct xe_device *xe)
+/**
+ * xe_pat_init_early() - Init early pat table operation.
+ * @xe: the &xe_device
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_pat_init_early(struct xe_device *xe)
 {
 	if (GRAPHICS_VER(xe) == 30 || GRAPHICS_VER(xe) == 20) {
 		xe->pat.ops = &xe2_pat_ops;
@@ -444,6 +450,7 @@ void xe_pat_init_early(struct xe_device *xe)
 		 */
 		drm_err(&xe->drm, "Missing PAT table for platform with graphics version %d.%02d!\n",
 			GRAPHICS_VER(xe), GRAPHICS_VERx100(xe) % 100);
+		return -ENODATA;
 	}
 
 	/* VFs can't program nor dump PAT settings */
@@ -453,6 +460,8 @@ void xe_pat_init_early(struct xe_device *xe)
 	xe_assert(xe, !xe->pat.ops || xe->pat.ops->dump);
 	xe_assert(xe, !xe->pat.ops || xe->pat.ops->program_graphics);
 	xe_assert(xe, !xe->pat.ops || MEDIA_VER(xe) < 13 || xe->pat.ops->program_media);
+
+	return 0;
 }
 
 void xe_pat_init(struct xe_gt *gt)
diff --git a/drivers/gpu/drm/xe/xe_pat.h b/drivers/gpu/drm/xe/xe_pat.h
index 12cb6ec39d34c..7344b8d7c4803 100644
--- a/drivers/gpu/drm/xe/xe_pat.h
+++ b/drivers/gpu/drm/xe/xe_pat.h
@@ -34,8 +34,10 @@ struct xe_pat_table_entry {
 /**
  * xe_pat_init_early - SW initialization, setting up data based on device
  * @xe: xe device
+ *
+ * Return: 0 on success or a negative error code on failure.
  */
-void xe_pat_init_early(struct xe_device *xe);
+int xe_pat_init_early(struct xe_device *xe);
 
 /**
  * xe_pat_init - Program HW PAT table
-- 
2.53.0



