Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869227;
	b=34iqTyIrh6j4eVzKLlvlJPNwKNHx2TPBKkIgX/3911UxWcPE4wW2ZxHcvWLe8aQ65ZNc
	 Y9eqsi1K/EpvM0bRWc4zlWSM0l9aH8fA4/+JBEF3ryp6+yaBFi0Wb3RgWBE7fZ+F9oSMV
	 HUpaK0CRn/DzWNDYF+K9vMlN5I2u620WaCtYtFCdVWM63FuFcyxgIqiVJbH1Uc1w8qHSQ
	 IciaJObqdRrVo3jwAb9KhNNU0Fm56BPbbnhsfOnlYgdsbx1YPCZK3emV6ueOFed7H5tim
	 7HlXy6EiaPBI3c9dG1g34RY72WedDibmr01pQVEVUQou9a2uHihiLm/NEtBfatQxfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j5+ezUoEznBaUQwZyOYyV7dK1Bl/RrdFlSmzGl9EMJ0=;
	b=xKMOctF0qmPS3AmqVxKMJeL/sLtwE0K3oUHCJqhknHIEIDBHy4Z2DmmuxEpC+z0dwt/y
	 0PE4l9ABtBUcqHozRFzViJN8vCgPHOjZBejSbSY8yvLtwaIVgITTK+ngItUUSoNME1Zap
	 rDlTp5xnsz/ZSvK8khci8Rr5gWLZIiEXHDjXPu4T3uvGvPgnCW+pkbF+D1qQ1Ocd+EZu9
	 HOgMXarAKxvfWzms3UCECAoh+WRsm7tVrSuNep/eAhBNK1IW4ZbVP2Ay3W0GzhirXO9hw
	 znnW6YfQOXFvFNGtyHHtGxqeAOmp6ShjiAaiv8C4V4jAEsCuLk40OFr4kEPbm2bwK0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="o2fQ3Q/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535EC606A31A;
	Mon, 21 Dec 2026 16:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o2fQ3Q/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B527D1F000DA;
	Mon, 21 Dec 2026 16:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869227;
	bh=j5+ezUoEznBaUQwZyOYyV7dK1Bl/RrdFlSmzGl9EMJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o2fQ3Q/Bbvx+Ko/RtDz+rwTiTWDNjp92117GhX4j5bGLsf3ElW73nhdHJjI1FjKT1
	 ivDKNhB+iwMXF/j+dE2IrjzkwVk97gKwm+llH7axAAZfUfb1Opqpaqrx1dS96tjVzX
	 j8j9AxnMxzs56TymkNlXYIMQgiMj57oBvy7cSKUU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	mahuixin <enjoyyourlife615@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 310/359] tools/bootconfig: Return parse errors for standalone configs
Date: Mon, 21 Dec 2026 16:53:30 +0100
Message-ID: <20261221155113.236941472@linuxfoundation.org>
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
index 1d3dff09a5c37..ca29743e501eb 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -378,7 +378,10 @@ static int show_xbc(const char *path, bool list, bool render_cmdline)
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
 	if (render_cmdline)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 54930c364f0dd..401ad90879924 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -269,6 +269,13 @@ xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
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



