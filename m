Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440249;
	b=lqFykVc9WbgsMdA8qmracfLfYgu10XnyUtr+jrej1xczc5Qgk7mMQrhZBI7qSLUtzpqL
	 gubVQyEfE1di1812GRSoaG/F8Y6oHN69GH6uLgc+dT/BPnZifb73PyBAEmrSMkTbnx0Gl
	 lpcNagwWrizr4edOFpFuCJDx66qUL7cQya2fHtIrc7OtJVsshLX7egKZ1XKg7aZi80klY
	 rcXldzdT3eal5voEA3JsLt6c5cEceRU5A0Vbp+R/Hi9+41T/Zbe9VrUvQFLbLy0ndZIdk
	 iE1xvgOIxlpT6/fp5tHaKlS+c5k9HzeSIrdCz4vbdWVchRV97wb9b8LAbdmfqMee90w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/kTAnn9MyuOFAp75s47VlT0+tPO8ALxlsoRAnMqNLWg=;
	b=vNuHp2cmkGrxe/S2V0c9YJ/Z0Q6j1TeYMR6ekAO47Cf1t7kzCFOR6qwVDBIVKCePv0nT
	 ZpctO5FDJXup0OrDDgR6cy4A/9ncl8CUytq8rbzjngD9Y2AUg0byvzU9lufGbprCPNf62
	 slLbNFp9UxyLsB/6bmUoXkkO/HuD+SpI/6u/mSl8eTDiJxLb3CM21aPB2teblmH/g44c1
	 41/vhx7En0P7F1hjG2qMj3N4x53RdHuLegWIMfCIpNwJWQzOyIPAGajpwHgnqE+B2xOLw
	 vDLZh4D6mwMPlJKSQRGVeIYE6z0RYbZgVBX8kK+Km2vR7CDDAVELaQz5iJGPskyKkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UHwhmZwl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D599606A337;
	Wed, 16 Dec 2026 16:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UHwhmZwl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB941F01565;
	Wed, 16 Dec 2026 16:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440248;
	bh=/kTAnn9MyuOFAp75s47VlT0+tPO8ALxlsoRAnMqNLWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UHwhmZwlmQUNc8p44afy/2wRVOsLn9iwx2QeXsshdMGjZqanGgwQ9JHECxGJotSQL
	 cyJgVAmXT3Ilk3kfq6Iw66nfnS8QkNQxHYWlwt7XCdwWiqz16FBeR2dRT36XPstzDG
	 IepDp9I+cjjgOzcEv2CIjwDx61G4WR3I3dSBTFik=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"arighi@nvidia.com, maghasi@disroot.org, stable@vger.kernel.org, tj@kernel.org, jserv@ccns.ncku.edu.tw, chia7712@gmail.com, Cheng-Yang Chou" <cheng-yang.chou@linux.dev>,
	Masoud Aghasi <maghasi@disroot.org>,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 6.18 985/986] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Wed, 16 Dec 2026 15:54:04 +0100
Message-ID: <20261216145352.611283057@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrea Righi <arighi@nvidia.com>

commit b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70 upstream.

The bstr kfuncs pass their format string to bpf_bprintf_prepare() with a
UINT_MAX length, but the verifier only checks that a single byte is
readable. An unterminated format makes strnchr() scan past the end of
the BPF object (overflowing the int parsing index past INT_MAX bytes),
and a format in writable .data can change between bpf_bprintf_prepare()
and bstr_printf(), which then interprets unvalidated arguments.

Fix this by snapshotting the format into a private kernel buffer with a
bounded, fault-safe read and using only the snapshot for both steps.
Formats of SCX_BSTR_FMT_LEN (1024) bytes or more, including the NUL, are
rejected with -E2BIG. The buffer lives next to the existing output
buffers in scx_exit_info and scx_bstr_buf, which already have a single
user at any time, and nested scx_bpf_dump_bstr() calls from tracing
programs on the dumping CPU are ignored so they can't replace the
snapshot of the outer call.

The bounded read may still go up to SCX_BSTR_FMT_LEN bytes past the BPF
object, which is fine since loading struct_ops requires CAP_PERFMON.
The kfunc prototypes are unchanged, so existing and newly built BPF
schedulers keep working on both old and fixed kernels.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Reported-by: Masoud Aghasi <maghasi@disroot.org>
Link: https://lore.kernel.org/r/20261130054957.570822-1-maghasi@disroot.org
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ chengyang: 6.18 formats exit messages in scx_exit_bstr_buf, so snapshot
  the format only in struct scx_bstr_buf ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext.c          |   64 ++++++++++++++++++++++++++++++++++----------
 kernel/sched/ext_internal.h |    1 
 2 files changed, 51 insertions(+), 14 deletions(-)

--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -127,6 +127,7 @@ static struct scx_dsp_ctx __percpu *scx_
 /* string formatting from BPF */
 struct scx_bstr_buf {
 	u64			data[MAX_BPRINTF_VARARGS];
+	char			fmt[SCX_BSTR_FMT_LEN];
 	char			line[SCX_EXIT_MSG_LEN];
 };
 
@@ -137,6 +138,7 @@ static struct scx_bstr_buf scx_exit_bstr
 struct scx_dump_data {
 	s32			cpu;
 	bool			first;
+	bool			busy;
 	s32			cursor;
 	struct seq_buf		*s;
 	const char		*prefix;
@@ -6540,13 +6542,35 @@ __bpf_kfunc void bpf_iter_scx_dsq_destro
 
 __bpf_kfunc_end_defs();
 
-static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
-			 size_t line_size, char *fmt, unsigned long long *data,
-			 u32 data__sz)
+/*
+ * @fmt may be unterminated and writable by BPF, use only the bounded copy in
+ * @dst to prepare and format the string.
+ */
+static s32 scx_snapshot_fmt(char *dst, size_t size, const char *fmt)
+{
+	long ret = strncpy_from_kernel_nofault(dst, fmt, size);
+
+	if (ret < 0)
+		return ret;
+	/* @size means truncated or NUL in the last byte, reject both */
+	if (ret == size)
+		return -E2BIG;
+	return 0;
+}
+
+static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *fmt_buf,
+			 char *line_buf, size_t line_size, const char *fmt,
+			 unsigned long long *data, u32 data__sz)
 {
 	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
 	s32 ret;
 
+	ret = scx_snapshot_fmt(fmt_buf, SCX_BSTR_FMT_LEN, fmt);
+	if (ret < 0) {
+		scx_error(sch, "failed to read format string (%d)", ret);
+		return ret;
+	}
+
 	if (data__sz % 8 || data__sz > MAX_BPRINTF_VARARGS * 8 ||
 	    (data__sz && !data)) {
 		scx_error(sch, "invalid data=%p and data__sz=%u", (void *)data, data__sz);
@@ -6559,18 +6583,17 @@ static s32 __bstr_format(struct scx_sche
 		return ret;
 	}
 
-	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
-				  &bprintf_data);
+	ret = bpf_bprintf_prepare(fmt_buf, SCX_BSTR_FMT_LEN, data_buf,
+				  data__sz / 8, &bprintf_data);
 	if (ret < 0) {
 		scx_error(sch, "format preparation failed (%d)", ret);
 		return ret;
 	}
 
-	ret = bstr_printf(line_buf, line_size, fmt,
-			  bprintf_data.bin_args);
+	ret = bstr_printf(line_buf, line_size, fmt_buf, bprintf_data.bin_args);
 	bpf_bprintf_cleanup(&bprintf_data);
 	if (ret < 0) {
-		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt, data, data__sz);
+		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt_buf, data, data__sz);
 		return ret;
 	}
 
@@ -6580,8 +6603,8 @@ static s32 __bstr_format(struct scx_sche
 static s32 bstr_format(struct scx_sched *sch, struct scx_bstr_buf *buf,
 		       char *fmt, unsigned long long *data, u32 data__sz)
 {
-	return __bstr_format(sch, buf->data, buf->line, sizeof(buf->line),
-			     fmt, data, data__sz);
+	return __bstr_format(sch, buf->data, buf->fmt, buf->line,
+			     sizeof(buf->line), fmt, data, data__sz);
 }
 
 __bpf_kfunc_start_defs();
@@ -6664,20 +6687,30 @@ __bpf_kfunc void scx_bpf_dump_bstr(char
 		return;
 	}
 
+	/*
+	 * A tracing program can call this on the dumping CPU in the middle of
+	 * another invocation. Ignore nested calls, they would clobber the shared
+	 * buffers of the outer one.
+	 */
+	if (READ_ONCE(dd->busy))
+		return;
+	WRITE_ONCE(dd->busy, true);
+	barrier();
+
 	/* append the formatted string to the line buf */
-	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
+	ret = __bstr_format(sch, buf->data, buf->fmt, buf->line + dd->cursor,
 			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
 	if (ret < 0) {
 		dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
-			  dd->prefix, fmt, data, data__sz, ret);
-		return;
+			  dd->prefix, buf->fmt, data, data__sz, ret);
+		goto out;
 	}
 
 	dd->cursor += ret;
 	dd->cursor = min_t(s32, dd->cursor, sizeof(buf->line));
 
 	if (!dd->cursor)
-		return;
+		goto out;
 
 	/*
 	 * If the line buf overflowed or ends in a newline, flush it into the
@@ -6689,6 +6722,9 @@ __bpf_kfunc void scx_bpf_dump_bstr(char
 	 */
 	if (dd->cursor >= sizeof(buf->line) || buf->line[dd->cursor - 1] == '\n')
 		ops_dump_flush();
+out:
+	barrier();
+	WRITE_ONCE(dd->busy, false);
 }
 
 /**
--- a/kernel/sched/ext_internal.h
+++ b/kernel/sched/ext_internal.h
@@ -14,6 +14,7 @@ enum scx_consts {
 
 	SCX_EXIT_BT_LEN			= 64,
 	SCX_EXIT_MSG_LEN		= 1024,
+	SCX_BSTR_FMT_LEN		= 1024,
 	SCX_EXIT_DUMP_DFL_LEN		= 32768,
 
 	SCX_CPUPERF_ONE			= SCHED_CAPACITY_SCALE,


