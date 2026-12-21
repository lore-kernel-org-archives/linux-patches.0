Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870022;
	b=pkvio+W5iNu6K5PUP8ZPtG0fvyOnRAUHcTgbLYQNEHlCnf2X55GPenj+5o4JMqSgJSZo
	 cR4bMbjQSrU01VkL7ObiNYCSbbTu7HQHY3tbATy0+MTo49ZF+dFahOZ4Q2CwQIbAmhDdX
	 4Furq3WUOU7t35A2GxkVLCJFDUbYlD8c/j0krpLAlbeuyuCfvAYXrwKgym0IXUC6dmbjo
	 h2k/iSxo4TzcaehWLcmoLCHG+nXMx3DbbQaryah9j8il7OCqe4awVFqV87vIXm8leJsYf
	 sissyWw/C7g9ymVg2JKYZJkxnYOEnQuIfdUO62KJb3fxUMBwOX3H2NrESp69EE8fNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dCAQ6UxhmrjvJBCuW7Wku2iKsSW+zQFp9dts3xDcl00=;
	b=XYJgQmas/m2ahHxzD6bDpgiQej7M1YdxtOfqlIDvB50lpM4QCxBe+0J5OP/FogdVYs2a
	 fGWOCJAJLOq0Gm3jxfdkepwPzet+xpuTrThT/fnmCjStKpis9D9HRvLf5kRdo8o+AcK9g
	 CEyUDpEnJnB2Zx1ol5LFPUt4fHXecyEaStLrTYECrHzK+vKM6uk46KzgrBA2HrEKYVUsF
	 9CI/dlTslfuzwku3aVw32+8FbYEsOeMsf75lOkqWkRjQMQiIRKrRB3lIEOf5O0WQirN7c
	 vUUnEoujCpSLmQ5VPm8wlojPJkyrEOji9lmcjsG9kWfXgH1qFsuqTnQ2HJ3x3aMUBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Dpqit4G/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76197606A31A;
	Mon, 21 Dec 2026 16:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dpqit4G/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72451F000D9;
	Mon, 21 Dec 2026 16:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870022;
	bh=dCAQ6UxhmrjvJBCuW7Wku2iKsSW+zQFp9dts3xDcl00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dpqit4G/QIuEOG7SVssAYkyhLgTDm20TNXJx5y1P5nMowSfVXvDiMLlvhwjlm42Y5
	 FjWHaX6LSs/GSOLuoV7uMDyjOSCZObhGdniYCUrupjObiCTB7C/dzHbF4avtzQOE4r
	 iOXq8LuOqPvt/RuYV5yOYzBe0Mlxz7zGHfMKAy4k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	mahuixin <enjoyyourlife615@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 268/336] tools/bootconfig: Return parse errors for standalone configs
Date: Mon, 21 Dec 2026 16:53:29 +0100
Message-ID: <20261221155109.606876086@linuxfoundation.org>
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

From: mahuixin <enjoyyourlife615@gmail.com>

[ Upstream commit 002a3dcb5ed496158fe372343b094db1418c6619 ]

When a standalone bootconfig file fails to parse, show_xbc() reports the
error but returns the file size. If the size is a multiple of 256, the
shell sees a zero exit status. In particular, Kbuild can accept the empty
output from bootconfig -C as the generated embedded kernel command line.

Return the parser's error instead of the file size. Keep returning
success for an empty file, which can also be an initrd with no bootconfig.

Add coverage for all three display modes with a 256-byte config missing
a closing brace. The new cases fail before the change and all 115 checks
pass afterwards on arm64 Linux. Also exercised Kbuild's
lib/embedded_cmdline.bin target. With the same invalid config, make now
fails and removes the output file. A valid config produces the expected
command line.

AI assistance: OpenAI Codex identified the error path, prepared the
change and changelog, and wrote and ran the regression tests.

Link: https://lore.kernel.org/all/20261214173105.84738-1-enjoyyourlife615@gmail.com/

Fixes: d052e1c6909f ("tools/bootconfig: Show bootconfig compact tree from bootconfig file")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/main.c             | 5 ++++-
 tools/bootconfig/test-bootconfig.sh | 7 +++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 7e01591f5b757..a7b1ac0acd405 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -344,7 +344,10 @@ static int show_xbc(const char *path, bool list)
 			pr_err("Failed to load a boot config: %d\n", ret);
 			goto out;
 		}
-		if (init_xbc_with_error(buf, ret) < 0)
+		if (!ret)
+			goto out;
+		ret = init_xbc_with_error(buf, ret);
+		if (ret < 0)
 			goto out;
 	}
 	if (list)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index a005a69fe0e6c..e18e6a87d4749 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -260,6 +260,13 @@ xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
 $BOOTCONF -a samples/bad-tree.bconf $INITRD > $OUTFILE 2>&1
 xpass grep -q "Brace.is.not.closed.at.2:1" $OUTFILE
 
+echo "Display commands must fail on invalid bootconfig files"
+# A 256-byte file size would be truncated to a zero exit status.
+printf '%-256s' 'kernel { loglevel = 4;' > "$TEMPCONF"
+xfail "$BOOTCONF" "$TEMPCONF"
+xfail "$BOOTCONF" -l "$TEMPCONF"
+xfail "$BOOTCONF" -C "$TEMPCONF"
+
 echo "Mixed value and subkey depth/length limits"
 cat > $TEMPCONF << EOF
 k1 = v1
-- 
2.53.0



