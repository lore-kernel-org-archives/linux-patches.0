Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914906;
	b=c/h/jL2W1ipi51D6c/vMUv4xmTnVSXC5k/aEJk8CXn6VLFhN5cixFUJ8Q0S4O5r9ZMix
	 qTzINgFJpty91vAFx8W1Yo8qPV464ie5BV7gGRVual3CaxS7WZodx3skQD+vNXOevyGg2
	 P2H3FOLKvoyPg3yf3a+GPfIntxKrpqDmV2hlcmjFHkUeoZbjOzzMNBI9pt42pLmaLmS+A
	 j+rQ8SSccLEV1zscdHkYIg/5ggKRrZSHj0mJWwKrMHaBpjybjtqGvtCPa6/ebRUFCxlaw
	 EUPTmvmvEvBfPPxZmx/xFq4Vqrh7hMuiw/khe1O47FbilB+73zc2feuwNwNdB9I3vGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MZGNlMQNDWi9nBP8ukm+q/xN0n8MwsfIbFPgcBSR1bg=;
	b=NiQz7kReDIT0ZbSMGJMowWaaTSnz/gq/qOWq+ha8l+IqhVolAjOdfp6pDfbW6QIWAdya
	 JjClWp62aNFcj3wxQk6P3pdSY1SOpll8E55pNoNHKBf27wyS9wxYLXB/PJoglbB65NTCd
	 mJG+0JW0BeD0/Wve9eL49Gv9Jew590i/3fL4I5XXsya6sO4Uqm6oFij/jgR6ehsFKkf8y
	 Rkji1oYwL87W2anWRqWVkQJfyq8eKmLk5yqfcesAI0CuugGdf/KBXT89h+nFJPsr3SYzZ
	 TMJ4qtEUk8JlDUU8KfSb5GAiO2p2LAS0N1h6tLKBpGPCEj1qgmrCEwCdVEUbPuCBgqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z1Y0hsQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9891D606A6AE;
	Thu, 10 Dec 2026 15:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z1Y0hsQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDEB11F0092B;
	Thu, 10 Dec 2026 15:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914906;
	bh=MZGNlMQNDWi9nBP8ukm+q/xN0n8MwsfIbFPgcBSR1bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z1Y0hsQYtjctxqNzDle73ld5Wt+sx36A/ek6xzpG+I02aeQEwI+BO1C/pa6pUB8l5
	 PRBCGdCalLmAB+JgyXJwdpQZ5nDSzKD3ESsa7Abn8lEuej6Y2tbmfWgqizX8BY+iH8
	 D6Su9tcWHsgji+kwLu+zbhrqvMVQE3puBsp44RNc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Charles <daniel.charles@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 395/592] drm/xe/pm: Apply tile workarounds after PCODE initialization
Date: Thu, 10 Dec 2026 14:37:46 +0100
Message-ID: <20261210134042.322791963@linuxfoundation.org>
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

From: Daniel Charles <daniel.charles@intel.com>

[ Upstream commit a17c5ed0dc715d2e39d00e33372cb094209ac8ef ]

Tile workarounds program SoC registers through MMIO. Wait for PCODE
initialization to complete before applying them during system resume,
since MMIO access may be blocked until SoC initialization completes.

Also apply tile workarounds after PCODE initialization on D3cold runtime
resume, so their register settings are restored after power loss. Keep
both paths ordered before early GT resume.

Fixes: 0d0534750f9d ("drm/xe/wa: Apply tile workarounds at probe/resume")
Signed-off-by: Daniel Charles <daniel.charles@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
Link: https://patch.msgid.link/20261103021418.654723-2-daniel.charles@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
(cherry picked from commit 641ffb2132839242e49a158d2aea579a75fa2e8e)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Kept GT C6 disabling outside the D3cold block so it still runs on every runtime resume. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_pm.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index bf2b2436c0917..97e1ba6a69d16 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -167,13 +167,13 @@ int xe_pm_resume(struct xe_device *xe)
 	drm_dbg(&xe->drm, "Resuming device\n");
 	trace_xe_pm_resume(xe, __builtin_return_address(0));
 
-	for_each_tile(tile, xe, id)
-		xe_wa_apply_tile_workarounds(tile);
-
 	err = xe_pcode_ready(xe, true);
 	if (err)
 		return err;
 
+	for_each_tile(tile, xe, id)
+		xe_wa_apply_tile_workarounds(tile);
+
 	for_each_gt(gt, xe, id)
 		xe_gt_idle_disable_c6(gt);
 
@@ -452,6 +452,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
  */
 int xe_pm_runtime_resume(struct xe_device *xe)
 {
+	struct xe_tile *tile;
 	struct xe_gt *gt;
 	u8 id;
 	int err = 0;
@@ -466,6 +467,9 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 		err = xe_pcode_ready(xe, true);
 		if (err)
 			goto out;
+
+		for_each_tile(tile, xe, id)
+			xe_wa_apply_tile_workarounds(tile);
 	}
 
 	for_each_gt(gt, xe, id)
-- 
2.53.0



