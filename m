Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435409;
	b=J50NLEVzBl+t2rFGdFXI+n/kzygamAYowKcaKYUesc6jlZKbtSc5B6YZdjDYVlKrt6P1
	 oC/M49B5q/XNkKl8kjaXXljbFlqJ5tj9gzzreLYl3PW8e3VF5PZsHPRovXnXI6j2KxsO/
	 Fdm+4XzPoOePYJYeGpeXt7lKuC8698yId/PIapXgxi+FQrAzp6Htguj2VZEsM5zyPXtdp
	 rGShK4ODNsZw5tjNkxpHni0al8LFomx54o8kC6+FmKN+nMBENkzZyMuOWTWZxjdSvCvlr
	 56b00f73R0X66ZRES6bz219GcRZDcMENHjR7yJ8lz+8NNv9/pYBC3dNjfxVXEtKEwXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sNRDi4kNBn0zjXT1ZEGBzxVkc7NFOyg46vH61XQbMPU=;
	b=cmLYa5Kj6gkhaAlIaf+ITMfvFADx2seF9TjRWJMZouwMXoTSIWElK96NupT9yPeI2k6y
	 ESwXypZJ9NuE3Ca9k71b9aSqHX0DNGRgzaWqiBqpjlGop1nNJz5wIg/xLP9HYczU7t+vV
	 1M++Gbw3BWE56b7470XyG/zZ7YHVlOoXYBQ8kSmu0OIZN2+G/IB1RYvNEBwGdGEX6oE64
	 xoXS3zXZu8LEftXotpKwBi7+uP0xLw11x/VDwGfCLOEQ6QV7YcgxYC3vwD2CB6GQZqlhR
	 c3s1j0tTB0VebiJH5pX6yFo2aw1k69e1d1ikUkeRNWmw5Sf7aAy9Jt/eX/EZSAgt9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YH8yBh9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B747A606A320;
	Wed, 16 Dec 2026 15:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YH8yBh9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188721F00936;
	Wed, 16 Dec 2026 15:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435409;
	bh=sNRDi4kNBn0zjXT1ZEGBzxVkc7NFOyg46vH61XQbMPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YH8yBh9n0iYrhM5omW0rDBsuX9G17Qsnfo1Ee6ApR1DIZF8fwr16FHxzUnSy/pzqI
	 8XxOyjPZatJb/9DjEWaQLJbIHTFf18H4hcB3h4KWbIz/4r/m/98+GPUG6QycCETTED
	 R1FLAzEOkdSQzch6UoKBHRV3JlfsqIk9VINmT7vU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot@kernel.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Jan Maslak <jan.maslak@intel.com>,
	Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH 7.3 0689/1124] drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
Date: Wed, 16 Dec 2026 15:47:10 +0100
Message-ID: <20261216145400.001242731@linuxfoundation.org>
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

From: Matthew Auld <matthew.auld@intel.com>

commit 12c25fd4c2db61014c3f80447b94ae49dc1b1685 upstream.

Fix the bb sizing in pte_update_cmd_size() to match what we emit in
build_pt_update_batch_sram() on non-4K PAGE_SIZE hosts. For example,
with 64K PAGE_SIZE we round down the number of GPU PTEs per SDI to
be naturally aligned to 16, but that means we don't get the full
MAX_PTE_PER_SDI (510) per packet, so we might need more SDI packets than
we sized for in the bb.

Reported-by: sashiko-bot@kernel.org
Closes: https://sashiko.dev/#/message/sashiko-outbox-237412%40kernel.org
Fixes: 55991d854f65 ("drm/xe: Fix build_pt_update_batch_sram for non-4K PAGE_SIZE")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Jan Maslak <jan.maslak@intel.com>
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261130-migrate-sram-pt-size-v1-1-ab3ff81590b1@intel.com
(cherry picked from commit c8a583952d699168516cbe4387022facaba345d2)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_migrate.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -2105,21 +2105,23 @@ void xe_migrate_wait(struct xe_migrate *
 
 static u32 pte_update_cmd_size(u64 size)
 {
-	u32 num_dword;
+	u32 max_pte_per_sdi = ALIGN_DOWN(MAX_PTE_PER_SDI,
+					 PAGE_SIZE / XE_PAGE_SIZE);
 	u64 entries = DIV_U64_ROUND_UP(size, XE_PAGE_SIZE);
+	u32 num_dword;
 
 	XE_WARN_ON(size > MAX_PREEMPTDISABLE_TRANSFER);
 
 	/*
 	 * MI_STORE_DATA_IMM command is used to update page table. Each
-	 * instruction can update maximumly MAX_PTE_PER_SDI pte entries. To
-	 * update n (n <= MAX_PTE_PER_SDI) pte entries, we need:
+	 * instruction can update at most max_pte_per_sdi pte entries. To
+	 * update n (n <= max_pte_per_sdi) pte entries, we need:
 	 *
 	 * - 1 dword for the MI_STORE_DATA_IMM command header (opcode etc)
 	 * - 2 dword for the page table's physical location
 	 * - 2*n dword for value of pte to fill (each pte entry is 2 dwords)
 	 */
-	num_dword = (1 + 2) * DIV_U64_ROUND_UP(entries, MAX_PTE_PER_SDI);
+	num_dword = (1 + 2) * DIV_U64_ROUND_UP(entries, max_pte_per_sdi);
 	num_dword += entries * 2;
 
 	return num_dword;


