Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870017;
	b=T91uqB+iRcKKCtWgx87u8Cf1/QMDifwwZPzYc39wxnw6pN2K7zHI3sEg9KKlgnz4yT5+
	 7N8/Tg0rF5vyYvKuoSqYCYof154vdjqUTajR3RqF4czMTdWLLC2OpcLVhBzEkPuidl9wg
	 HflMgGEQsfEIeutveDlr1dlF20C4YYMvBh5DaJqXIT6wHwUAv4iHgCx8aTCsQNrunwkh3
	 EFpSus3fuENoZzGDYPDHgqfWlWTwlxmFVEFmcoiqueKEf1NI5Qg+4IFbuGKRX7YID6iub
	 XFsM7RNCUDhGbSwXrg3nuFzDTAxJUQBihc1K7sASFKWBwVwOQwqbOku50lep+FvH8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fa6ZVZPkVJLRu5rhixfpAY0M9utN4eGUhW0SwQwy3B0=;
	b=3zixkOPCBRyr8iNmK+T4u1dcllCoJFvC1RP6zjvDqAUuxCiPZsAptt+LO6EaNKzl/OLU
	 p+GcSno7ZI2tQgkqjBgVAwHLgE2Ah9ZswfmcLt0ZfEs4gSZxP9bd1uT1+ndoNvKtiF6iY
	 VLnQjexhagMQpSoePhf1HKD3RmCWtkW/gf+wDz/+SOrYhGo7LGuU7CMJcUpqs7l+prG0a
	 XZwlTGQr1BdE8OdVFDIEu270uJJo0knVfWS5w1i2/VvsnUVYbr8E97FSp8JqxZCqC0/Nu
	 AXJqJyFyWE4pub4+2TCZNxF8BVjstugn46HoNVeGx3Z36ubu2x9AtTNjTmEMjctmzlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5CmrQ+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F32B606A31A;
	Mon, 21 Dec 2026 16:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5CmrQ+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30011F000D9;
	Mon, 21 Dec 2026 16:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870017;
	bh=fa6ZVZPkVJLRu5rhixfpAY0M9utN4eGUhW0SwQwy3B0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5CmrQ+sGo4SI89uZ7fnKGvo0GWwMbqDLmHW189AU0in01EfMO/nsGMNhfOs7zMrn
	 msAjDuR5JBRWRiIsWUrLLba/9JdNihWsz7EyH0O84AMSzmew1XTM/9HQJSkWBo8F3Y
	 Qw/iI43C6VBt76Y8Fw3Hwmfnz7Kudmh4npRX/XRE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sang-Heon Jeon <ekffu200098@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 266/336] bootconfig: Reject unexpected data after null character
Date: Mon, 21 Dec 2026 16:53:27 +0100
Message-ID: <20261221155109.560197272@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index e38818dcdc862..bf4fa71d1e880 100644
--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -963,6 +963,13 @@ static int __init xbc_parse_tree(void)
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
index e0ae33cf29f44..7e01591f5b757 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -409,7 +409,9 @@ static int apply_xbc(const char *path, const char *xbc_path)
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
index f92a73593b691..af6199d84f7c0 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -232,6 +232,18 @@ $BOOTCONF -l $TEMPCONF > $OUTFILE
 printf 'foo = "val "\n' > $TEMPCONF
 xpass cmp $TEMPCONF $OUTFILE
 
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



