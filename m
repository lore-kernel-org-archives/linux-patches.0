Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435045;
	b=J1thTRmyppidyEKEGFQ+mpPsLu+a/D732PbtEMDLdHcV0l+USMIgNlseuYckYunE2VIC
	 97Zoml0x2Vlnos2c61RjVACHa1Wq05u5mVMHOXFCownmesPM8MBjcwq9ERcXUIJc5X08U
	 d8ddNkLS5Ypc/cWYiiBbW7oy6OOHuv0Asu2uP4YHOkINTf5ygw4LFdhIjiLvxFnj66Yk9
	 wl3UjDjCnngh5KBXqtBWTh+4QnZ4y958qy/+diYlFoExifIFLaxWhLglK/Zkw8bkTMXbg
	 Wesuhwa/uTqdbAP/JknA3i1faKF4c50cxLz0c7GnDrttGQFQyw9jUuuY83D9Rrl2EoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ChHpLwhW2oCV84ZrShTMYGs4lHzgVRxfVnUJbaNbUXQ=;
	b=i7XYBfj13jAQxpb0KUP27oDX+sGYQBxWH7wHHDttcg49juJDAXDzUAt5+hAqxtKYVZbl
	 dY37X/wAq9PnMWEdYj0OO0ZcoygOl9ILBC8+eMAfEM5gRWDb3nFrxCIEod0gO4MoAdDin
	 KAzoEDf2nuVUdYUaJQaFodI0MZDBWgo19B14/ym6Ks1Zy20NrfK3NEGWHzEg6/xe7UQ8b
	 7si7JBOLNZyg0Sb2RHDqjTxTBqn09KnESULmjTpf1NHzVmRyK9Q20hB8qsL+SUL/+mIMu
	 WqVCkzgimwL0qmvecTCVdx0Q31Dp6M25yl7F1R5NwEZreVtcRIDjiyUmrcRdpkhgM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2OFqovVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA9E606A31D;
	Wed, 16 Dec 2026 15:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2OFqovVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C351F0157A;
	Wed, 16 Dec 2026 15:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435045;
	bh=ChHpLwhW2oCV84ZrShTMYGs4lHzgVRxfVnUJbaNbUXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2OFqovVPLFzv6kcyNfzl1+NeJIkVJOf1PNvUrBQ1MAnLtwL9bHl7XXXfDhYzfCzPm
	 PP86DGiYUUJJ7XhTzdXkYBdnW+Q8BHk6eVuuJLkMeKa4j+ycxkXAPNb7O0hzHJSrIg
	 Gim95VAtoGnvG1JnFugAM/IvxowRgxSp113l+csk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rui Qi <qirui.001@bytedance.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 7.3 0560/1124] arm64: module: Use text-poke for late PLT/veneer emission
Date: Wed, 16 Dec 2026 15:45:01 +0100
Message-ID: <20261216145356.566516231@linuxfoundation.org>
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

From: Rui Qi <qirui.001@bytedance.com>

commit a7e632493acf33b7c17f922678377bc26b877d50 upstream.

module_emit_plt_entry() and module_emit_veneer_for_adrp() write PLT
entries into the .plt section by direct assignment.  Once a module is
fully formed its .plt is read-only/executable, so a late (livepatch)
relocation that falls back to PLT emission -- an out-of-range
R_AARCH64_CALL26/JUMP26, or an ADRP under CONFIG_ARM64_ERRATUM_843419
-- triggers a synchronous Data Abort and panics.

This is the same ROX premise that commit 91b89a634487 ("arm64/module:
Use text-poke API for late relocations.") handled for the relocation
writes through WRITE_PLACE(); the PLT/veneer emitters were left using
direct assignment.

The late path is reachable without remapping: klp_write_section_relocs()
applies .klp.rela.* sections through apply_relocate_add() with the patch
module already MODULE_STATE_LIVE, so .plt is ROX.

Route the emitters through the same text-poke write path the relocation
code already uses. Replace WRITE_PLACE() with an out-of-line
module_write_place() helper in module.c and declare it in
asm/module.h so both relocation code and the PLT and veneer emitters
can use it.

Once late writes go through text-poke they no longer fault on the ROX
mapping, so PLT slot exhaustion -- e.g. when livepatch relocations are
reapplied without resetting plt_num_entries -- would silently overwrite
memory beyond .plt instead of faulting.  Add a bounds check before each
write so exhaustion fails cleanly with -ENOEXEC instead of corrupting
memory.

Fixes: 91b89a634487 ("arm64/module: Use text-poke API for late relocations.")
Cc: stable@vger.kernel.org
Signed-off-by: Rui Qi <qirui.001@bytedance.com>
[catalin.marinas@arm.com: keep the spare .plt slot for the duplicate check]
[catalin.marinas@arm.com: declare module_write_place() in asm/module.h]
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/include/asm/module.h |    3 ++
 arch/arm64/kernel/module-plts.c |   23 +++++++++++----
 arch/arm64/kernel/module.c      |   59 ++++++++++++++++++++++++++++------------
 3 files changed, 62 insertions(+), 23 deletions(-)

--- a/arch/arm64/include/asm/module.h
+++ b/arch/arm64/include/asm/module.h
@@ -29,6 +29,9 @@ u64 module_emit_plt_entry(struct module
 u64 module_emit_veneer_for_adrp(struct module *mod, Elf64_Shdr *sechdrs,
 				void *loc, u64 val);
 
+void module_write_place(void *place, void *val, size_t len,
+			struct module *mod);
+
 struct plt_entry {
 	/*
 	 * A program that conforms to the AArch64 Procedure Call Standard
--- a/arch/arm64/kernel/module-plts.c
+++ b/arch/arm64/kernel/module-plts.c
@@ -76,11 +76,20 @@ u64 module_emit_plt_entry(struct module
 	int i = pltsec->plt_num_entries;
 	int j = i - 1;
 	u64 val = sym->st_value + rela->r_addend;
+	struct plt_entry entry;
 
 	if (is_forbidden_offset_for_adrp(&plt[i].adrp))
 		i++;
 
-	plt[i] = get_plt_entry(val, &plt[i]);
+	/*
+	 * The section has plt_max_entries + 1 slots; the last one is where a
+	 * duplicate of the final entry is built before being discarded.
+	 */
+	if (WARN_ON_ONCE(i > pltsec->plt_max_entries))
+		return 0;
+
+	entry = get_plt_entry(val, &plt[i]);
+	module_write_place(&plt[i], &entry, sizeof(entry), mod);
 
 	/*
 	 * Check if the entry we just created is a duplicate. Given that the
@@ -107,13 +116,14 @@ u64 module_emit_veneer_for_adrp(struct m
 	int i = pltsec->plt_num_entries++;
 	u32 br;
 	int rd;
-
-	if (WARN_ON(pltsec->plt_num_entries > pltsec->plt_max_entries))
-		return 0;
+	struct plt_entry entry;
 
 	if (is_forbidden_offset_for_adrp(&plt[i].adrp))
 		i = pltsec->plt_num_entries++;
 
+	if (WARN_ON_ONCE(pltsec->plt_num_entries > pltsec->plt_max_entries))
+		return 0;
+
 	/* get the destination register of the ADRP instruction */
 	rd = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RD,
 					  le32_to_cpup((__le32 *)loc));
@@ -121,8 +131,9 @@ u64 module_emit_veneer_for_adrp(struct m
 	br = aarch64_insn_gen_branch_imm((u64)&plt[i].br, (u64)loc + 4,
 					 AARCH64_INSN_BRANCH_NOLINK);
 
-	plt[i] = __get_adrp_add_pair(val, (u64)&plt[i], rd);
-	plt[i].br = cpu_to_le32(br);
+	entry = __get_adrp_add_pair(val, (u64)&plt[i], rd);
+	entry.br = cpu_to_le32(br);
+	module_write_place(&plt[i], &entry, sizeof(entry), mod);
 
 	return (u64)&plt[i];
 }
--- a/arch/arm64/kernel/module.c
+++ b/arch/arm64/kernel/module.c
@@ -18,6 +18,7 @@
 #include <linux/moduleloader.h>
 #include <linux/random.h>
 #include <linux/scs.h>
+#include <linux/string.h>
 
 #include <asm/alternative.h>
 #include <asm/insn.h>
@@ -49,14 +50,20 @@ static u64 do_reloc(enum aarch64_reloc_o
 	return 0;
 }
 
-#define WRITE_PLACE(place, val, mod) do {				\
-	__typeof__(val) __val = (val);					\
-									\
-	if (mod->state == MODULE_STATE_UNFORMED)			\
-		*(place) = __val;					\
-	else								\
-		aarch64_insn_copy(place, &(__val), sizeof(*place));	\
-} while (0)
+/*
+ * Write @len bytes from @val to @place within a module.  While the module is
+ * MODULE_STATE_UNFORMED the destination is writable and a plain copy is used;
+ * once the module is fully formed the region is read-only and executable, so
+ * the write is routed through the text-poke API.
+ */
+void module_write_place(void *place, void *val, size_t len,
+			struct module *mod)
+{
+	if (mod->state == MODULE_STATE_UNFORMED)
+		memcpy(place, val, len);
+	else
+		aarch64_insn_copy(place, val, len);
+}
 
 static int reloc_data(enum aarch64_reloc_op op, void *place, u64 val, int len,
 		      struct module *me)
@@ -76,8 +83,10 @@ static int reloc_data(enum aarch64_reloc
 	 */
 
 	switch (len) {
-	case 16:
-		WRITE_PLACE((s16 *)place, sval, me);
+	case 16: {
+		s16 v = sval;
+
+		module_write_place(place, &v, sizeof(v), me);
 		switch (op) {
 		case RELOC_OP_ABS:
 			if (sval < 0 || sval > U16_MAX)
@@ -92,8 +101,11 @@ static int reloc_data(enum aarch64_reloc
 			return 0;
 		}
 		break;
-	case 32:
-		WRITE_PLACE((s32 *)place, sval, me);
+	}
+	case 32: {
+		s32 v = sval;
+
+		module_write_place(place, &v, sizeof(v), me);
 		switch (op) {
 		case RELOC_OP_ABS:
 			if (sval < 0 || sval > U32_MAX)
@@ -108,9 +120,13 @@ static int reloc_data(enum aarch64_reloc
 			return 0;
 		}
 		break;
-	case 64:
-		WRITE_PLACE((s64 *)place, sval, me);
+	}
+	case 64: {
+		s64 v = sval;
+
+		module_write_place(place, &v, sizeof(v), me);
 		break;
+	}
 	default:
 		pr_err("Invalid length (%d) for data relocation\n", len);
 		return 0;
@@ -130,6 +146,7 @@ static int reloc_insn_movw(enum aarch64_
 	u64 imm;
 	s64 sval;
 	u32 insn = le32_to_cpu(*place);
+	__le32 v;
 
 	sval = do_reloc(op, place, val);
 	imm = sval >> lsb;
@@ -157,7 +174,9 @@ static int reloc_insn_movw(enum aarch64_
 
 	/* Update the instruction with the new encoding. */
 	insn = aarch64_insn_encode_immediate(AARCH64_INSN_IMM_16, insn, imm);
-	WRITE_PLACE(place, cpu_to_le32(insn), me);
+	v = cpu_to_le32(insn);
+
+	module_write_place(place, &v, sizeof(v), me);
 
 	if (imm > U16_MAX)
 		return -ERANGE;
@@ -172,6 +191,7 @@ static int reloc_insn_imm(enum aarch64_r
 	u64 imm, imm_mask;
 	s64 sval;
 	u32 insn = le32_to_cpu(*place);
+	__le32 v;
 
 	/* Calculate the relocation value. */
 	sval = do_reloc(op, place, val);
@@ -183,7 +203,9 @@ static int reloc_insn_imm(enum aarch64_r
 
 	/* Update the instruction's immediate field. */
 	insn = aarch64_insn_encode_immediate(imm_type, insn, imm);
-	WRITE_PLACE(place, cpu_to_le32(insn), me);
+	v = cpu_to_le32(insn);
+
+	module_write_place(place, &v, sizeof(v), me);
 
 	/*
 	 * Extract the upper value bits (including the sign bit) and
@@ -205,6 +227,7 @@ static int reloc_insn_adrp(struct module
 			   __le32 *place, u64 val, struct module *me)
 {
 	u32 insn;
+	__le32 v;
 
 	if (!is_forbidden_offset_for_adrp(place))
 		return reloc_insn_imm(RELOC_OP_PAGE, place, val, 12, 21,
@@ -224,7 +247,9 @@ static int reloc_insn_adrp(struct module
 						   AARCH64_INSN_BRANCH_NOLINK);
 	}
 
-	WRITE_PLACE(place, cpu_to_le32(insn), me);
+	v = cpu_to_le32(insn);
+
+	module_write_place(place, &v, sizeof(v), me);
 	return 0;
 }
 


