Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869222;
	b=bBRh0dt8TykCu+RLREmOP1NxxYeJ6vCnvNi4IXdBa8ZDZ3ixC7bLjmPju+ymBWzLy0iP
	 AyxIxdMdrk+mmdNsFjH4Q8pKxU0jJY3hotitUdj9Vmfr3wr6Uc2PdPDMfYHpOcbRHcjcb
	 UHOETf66aokPI6kgHDkg62rCMENVPt0+ei+w7Doahy2JBJVps7/Tism/hhjZLWVWhhFJv
	 vCHx3WM14dfcDG/3kizSmrJi/4grFazNe78OaGAN3uJl52Kxs4gXvuaXdhtH/7FfynCmU
	 cIDrcWFj/adZuBqsP/F/i9WDI1XOwMDfosM6wpW9f5D+KZHEgE0oLpov/9hbOynbIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GUtwlhBMis3a5f10N1zZoO+ct1XQiK7FaalnadMSF7A=;
	b=FlaKNn9/PBZK3QKpSsjs+FQTmLbDmvwktq/frXY4m6ivV3TzZCXvFm5QJKYzZJwMeFCH
	 YV6WCAQEASkcqvJPxpC3qPbxEohx1WVpCkiEBKiPmUWNDjrqNHCIdwc/enmHGLlwkPV9B
	 C0wqReM2bn9aiMo9/Z/eMYVX7O90YX+JKc+WU/0/zHQIOKe9Aw4axT8LuHAptVs9VT5yv
	 xe75JR2ih6X2tcXKZaAp1BrniqPA0adS7Cr+03OGzWaF7ytjqEiOu0qDcR0cBFQW3oxFT
	 PjLd7olbHJJHn8TQyLlfXXiAClhq/QqpubnjrhlExyhiyZPvWM8mj0AD0IGs9sku3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfGdsgka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE9E606A31A;
	Mon, 21 Dec 2026 16:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfGdsgka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B203C1F000D9;
	Mon, 21 Dec 2026 16:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869222;
	bh=GUtwlhBMis3a5f10N1zZoO+ct1XQiK7FaalnadMSF7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WfGdsgkak+24+iKBRAa616NgnVGbuXwXofRRrdYkWw0M2Fask2xVXmhPp6c0eE1vm
	 f7Cn9Vni/pGlU+DijSPZKOB/bgLQwGBkj9QUbHKOZh9QCQzmFWx5KH6Z7bwwTvyzLB
	 uw0SnucrFL0cYrUFhV+eunj2G1jEvfIB1+DpdWTE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sang-Heon Jeon <ekffu200098@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 308/359] bootconfig: Reject unexpected data after null character
Date: Mon, 21 Dec 2026 16:53:28 +0100
Message-ID: <20261221155113.190963420@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit fac634087ad85d2c6845cf3ead4fbf520274ca49 ]

If a bootconfig buffer contains an intermediate null character in the
middle of the configuration, xbc_parse_tree() stops at the null character
because string delimiter searches (e.g. strpbrk()) stop at '\0', and
cleanly breaks out of the loop without error. As a result, any
configuration data following the intermediate null character is silently
ignored, allowing unparsed or potentially malicious data to be hidden
after an early termination.

Fix this in xbc_parse_tree() by checking that no non-null data remains
between the parser termination point and the end of the input buffer.
Trailing null characters (such as alignment padding in initrd) continue
to be accepted as valid.

Also update apply_xbc() in tools/bootconfig/main.c to calculate the
buffer size based on the loaded file size rather than strlen(), so that
files with intermediate null characters are not truncated before
validation.

Link: https://lore.kernel.org/all/178913598628.248794.1048773774471250986.stgit@devnote2/

Assisted-by: LLM
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Reviewed-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Stable-dep-of: 002a3dcb5ed4 ("tools/bootconfig: Return parse errors for standalone configs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/bootconfig.c                    |  7 +++++++
 tools/bootconfig/main.c             |  4 +++-
 tools/bootconfig/test-bootconfig.sh | 12 ++++++++++++
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/lib/bootconfig.c b/lib/bootconfig.c
index 047d620b24d72..740683d4f3717 100644
--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -1121,6 +1121,13 @@ static int __init xbc_parse_tree(void)
 		}
 	} while (!ret);
 
+	if (!ret) {
+		while (p < xbc_data + xbc_data_size - 1 && *p == '\0')
+			p++;
+		if (p < xbc_data + xbc_data_size - 1)
+			ret = xbc_parse_error("Unexpected data after null character", p);
+	}
+
 	return ret;
 }
 
diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index d6bc41c587d73..1d3dff09a5c37 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -446,7 +446,9 @@ static int apply_xbc(const char *path, const char *xbc_path)
 		pr_err("Failed to load %s : %d\n", xbc_path, ret);
 		return ret;
 	}
-	size = strlen(buf) + 1;
+	size = ret;
+	if (size == 0 || buf[size - 1] != '\0')
+		size++;
 	csum = xbc_calc_checksum(buf, size);
 
 	/* Verify the data format */
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 2b6d3a36087f1..8624bbbf39347 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -241,6 +241,18 @@ EOF
 $BOOTCONF -a $TEMPCONF $INITRD 2> $OUTFILE
 xpass grep -q "1:1" $OUTFILE
 
+echo "Intermediate null character test"
+printf "key = value\n\0extra = data\n" > $TEMPCONF
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF -a $TEMPCONF $INITRD 2> $OUTFILE
+xpass grep -q "Unexpected" $OUTFILE
+
+echo "Trailing null character test"
+printf "key = value\n\0" > $TEMPCONF
+xpass $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF $INITRD > $OUTFILE
+xpass grep -q "value" $OUTFILE
+
 echo "=== expected failure cases ==="
 for i in samples/bad-* ; do
   xfail $BOOTCONF -a $i $INITRD
-- 
2.53.0



