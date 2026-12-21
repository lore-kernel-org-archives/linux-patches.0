Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869333;
	b=VBKYj6aicUwYG3EIKnSqliMinOQoCG3BM+R9Vdcbn2G/YVeVEbO+U2Vq6iW6gYp6dHMe
	 eN2Q7CYV/D2Mdfw23jmVk+h/8GnNvoGSJJmwWhggzPIj0Hb/tcfCqyjCL+7wJpA6zuOvC
	 boQkg1EF44DPq8YKWi8xRu97xq+FPjfrfXbJO4Rq22Ons7D0y79ne76PIVbYuRIBGLcg3
	 toQmgccbeurGHG81nS86hIxZARqP12uNMwllueOrQ4LeouJ7aBUZAUdK8S5InurY11xxs
	 b5Xn2f+jdjlgLGtfFDkhd2F14Ci3SeVHKC255J0tSt1UYKECLhhGGMlARVTPdpFyqbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvGSTDyJ0AjRP521TixotGfCZ5teODQSADwS1GNPEhQ=;
	b=s7Xg/9W/znBnUJbVbOHSXejOVBkhMZHIeWMRSJicF2q34/XAKAiRYSWafKFN5ukDC6fv
	 xgm33qib2GZfSRtpVNfO3WHVzQCyfNtKZFLWuIcCV5qk0UAxgh0X0clsrSUzF/vA9wJt9
	 qCuFFaM9EMYamEYvMtj/ENeIrdAMK71E4C8Vv5LYR9wXsq/zq0bc+mtEl7Gt9FNl3mkAn
	 ah1sxXIXQSf97ST/bvlQfMhR6PniACFzgvJl6yjHGYh3rEYlo+3fqGgZOkHvlHnCAy2I/
	 CyiDkHvuDysKs6k6Rill7HYPhCBttlSRgNggf3kV0MJquc7RM21jtIAKwSk1rGMBuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPkMCxMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48643606A31A;
	Mon, 21 Dec 2026 16:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPkMCxMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB211F000D9;
	Mon, 21 Dec 2026 16:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869332;
	bh=nvGSTDyJ0AjRP521TixotGfCZ5teODQSADwS1GNPEhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aPkMCxMRR+zWWeVeihDQJ9/93MMlO/g8j5QcjpbjA3vjAbG2hUxFRIRL+8LnG9w7F
	 LEkgHxjlqn6a5Zgta7arGMl28kD4Y52yFyqThdn+XY01YzDXFaw8VwMnT0CkMLaoJL
	 1TbBSO+o1qU8CD9C6XH4du2LRn/Dh39PMQftoeJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 353/359] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Mon, 21 Dec 2026 16:54:13 +0100
Message-ID: <20261221155114.220935649@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Sven Schnelle <svens@linux.ibm.com>

[ Upstream commit 5489d503c8931565a39d28daaf55e0227722a7c4 ]

These instructions can modify the PER bit and confuse kprobe
handling. Therefore forbid to place probes at these instructions. A
user can simply probe before the instruction.

Fixes: 4ba069b802c2 ("[S390] add kprobes support.")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/include/asm/kprobes.h |    7 +++----
 arch/s390/lib/probes.c          |   19 +++++++++++--------
 2 files changed, 14 insertions(+), 12 deletions(-)

--- a/arch/s390/include/asm/kprobes.h
+++ b/arch/s390/include/asm/kprobes.h
@@ -20,10 +20,9 @@
 
 #define BREAKPOINT_INSTRUCTION	0x0002
 
-#define FIXUP_PSW_NORMAL	0x08
-#define FIXUP_BRANCH_NOT_TAKEN	0x04
-#define FIXUP_RETURN_REGISTER	0x02
-#define FIXUP_NOT_REQUIRED	0x01
+#define FIXUP_PSW_NORMAL	0x04
+#define FIXUP_BRANCH_NOT_TAKEN	0x02
+#define FIXUP_RETURN_REGISTER	0x01
 
 int probe_is_prohibited_opcode(u16 *insn);
 int probe_get_fixup_type(u16 *insn);
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -16,8 +16,10 @@ int probe_is_prohibited_opcode(u16 *insn
 	switch (insn[0] >> 8) {
 	case 0x0c:	/* bassm */
 	case 0x0b:	/* bsm	 */
-	case 0x83:	/* diag  */
 	case 0x44:	/* ex	 */
+	case 0x80:	/* ssm   */
+	case 0x82:	/* lpsw  */
+	case 0x83:	/* diag  */
 	case 0xac:	/* stnsm */
 	case 0xad:	/* stosm */
 		return -EINVAL;
@@ -26,10 +28,18 @@ int probe_is_prohibited_opcode(u16 *insn
 		case 0x00: /* exrl   */
 			return -EINVAL;
 		}
+		break;
+	case 0xeb:
+		switch (insn[2] & 0xff) {
+		case 0x71: /* lpswey */
+			return -EINVAL;
+		}
+		break;
 	}
 	switch (insn[0]) {
 	case 0x0101:	/* pr	 */
 	case 0xb25a:	/* bsa	 */
+	case 0xb2b2:	/* lpswe */
 	case 0xb240:	/* bakr  */
 	case 0xb258:	/* bsg	 */
 	case 0xb218:	/* pc	 */
@@ -70,13 +80,6 @@ int probe_get_fixup_type(u16 *insn)
 	case 0x87:	/* bxle	*/
 		fixup = FIXUP_BRANCH_NOT_TAKEN;
 		break;
-	case 0x82:	/* lpsw	*/
-		fixup = FIXUP_NOT_REQUIRED;
-		break;
-	case 0xb2:	/* lpswe */
-		if ((insn[0] & 0xff) == 0xb2)
-			fixup = FIXUP_NOT_REQUIRED;
-		break;
 	case 0xb9:	/* bctgr */
 		if ((insn[0] & 0xff) == 0x46)
 			fixup = FIXUP_BRANCH_NOT_TAKEN;


