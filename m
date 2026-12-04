Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386456;
	b=U1hT4AcfMuhnPZe3ihfnv3IKbbGVVQ0HdaYzlhbSUSYJ2kxm99pgymvMMGin17B6ACja
	 TUbi4R6sNM6KGrpvevgtu2u+zQz4JJaLKwPwmjD1rC6sK7FcKksEPIkxBqIeiasuHTjmw
	 HpxGo6zaOKmPwQug67VQP4IdnB6q19U5MUuz99Ly6vzqVH8Ld5Ryhd2gtFrOlxUFOPpe9
	 UndU1nw8L4ZGZ80l+TRvCT6IkXj4PKw2yzCBkiD6M/CS51LqEleqckcvcYslHDQLox/f6
	 QSGEFKjTp9Z+AvxJw4vDQV2vHnN9ZEmsuyjJqcDVFtZLSgLxPSjlatQ35sQWhbQq7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSoC+Iti9X1jny3EyHnHMzjcZX9zi+glVxZU01p1BWY=;
	b=5sYYCX0/CE3sIf9TaT601ythuYEOLX95avfrkk0CQa89gGAFOrfaKci5r7afhr+F72YO
	 hGrFGMnePHd63dXSgYxTIahL9eTZmnCxlwe+9FP7eknKKoRts7q27RYROqIbsdKs+eRh3
	 cRWiXlf9t2vD0Jf1rk0GZ9VSRlM3iuafiBOErQjXMFkp6+CpSFDe/5TvNeMBrzFpoBb+/
	 0peRJEp8aRooiAwTGQlHdIQdx0+ZzpqsUaYwHOFFaRo1aBUzCKuwgdzMcO0O0CETc+BJr
	 3TWiNDIlRK0yM84GrjgAITM37OC5L3f32YhZbQroRqYcWuSSvL+Ao5OocmXF+ggvfNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kIPKReok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9AA606A32C;
	Fri,  4 Dec 2026 12:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kIPKReok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91BF31F00897;
	Fri,  4 Dec 2026 12:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386456;
	bh=VSoC+Iti9X1jny3EyHnHMzjcZX9zi+glVxZU01p1BWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kIPKReokfjmBz/xTrrm/7NzLIQJSTkH/XKhQkvY19BLIhp8HVIFZf7FpJrLamadaK
	 Y3jetGcFptASCuK9EEQiRKs1s0tqg3eC7gZEUAukQRxvJwOZuAuSUyOhQSpV5XQK4F
	 81J7xptr1cPV08E/6IjUPdY8lZPZS5CyDp42eyLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Max Altgelt <max.altgelt@nextron-systems.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0969/1167] bpf: dont skip other information if xlated_prog_insns is skipped
Date: Fri,  4 Dec 2026 19:06:36 +0900
Message-ID: <20261204100727.433395911@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Altgelt, Max (Nextron) <max.altgelt@nextron-systems.com>

[ Upstream commit 4722981cca373a338bbcf3a93ecf7144a892b03b ]

If xlated_prog_insns should not be exposed, other information
(such as func_info) still can and should be filled in.
Therefore, instead of directly terminating in this case,
continue with the normal flow.

Signed-off-by: Max Altgelt <max.altgelt@nextron-systems.com>
Link: https://lore.kernel.org/r/efd00fcec5e3e247af551632726e2a90c105fbd8.camel@nextron-systems.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Stable-dep-of: b8aa487429d4 ("bpf: Require CAP_PERFMON for dumps of xlated insns")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 459117e49c187..3dfc46a261f58 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4622,19 +4622,19 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 		struct bpf_insn *insns_sanitized;
 		bool fault;
 
-		if (prog->blinded && !bpf_dump_raw_ok(file->f_cred)) {
+		if (!prog->blinded || bpf_dump_raw_ok(file->f_cred)) {
+			insns_sanitized = bpf_insn_prepare_dump(prog, file->f_cred);
+			if (!insns_sanitized)
+				return -ENOMEM;
+			uinsns = u64_to_user_ptr(info.xlated_prog_insns);
+			ulen = min_t(u32, info.xlated_prog_len, ulen);
+			fault = copy_to_user(uinsns, insns_sanitized, ulen);
+			kfree(insns_sanitized);
+			if (fault)
+				return -EFAULT;
+		} else {
 			info.xlated_prog_insns = 0;
-			goto done;
 		}
-		insns_sanitized = bpf_insn_prepare_dump(prog, file->f_cred);
-		if (!insns_sanitized)
-			return -ENOMEM;
-		uinsns = u64_to_user_ptr(info.xlated_prog_insns);
-		ulen = min_t(u32, info.xlated_prog_len, ulen);
-		fault = copy_to_user(uinsns, insns_sanitized, ulen);
-		kfree(insns_sanitized);
-		if (fault)
-			return -EFAULT;
 	}
 
 	if (bpf_prog_is_offloaded(prog->aux)) {
-- 
2.53.0



