Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496377;
	b=QDlyDZdz5L4rqbtKmNufqY72l2Gjz6g51MJOvzW022Wjubr9iNF4XG8tothMVMOuO6NC
	 s7PB3pCABfWYuFIYeUsP2pOP6i9RqCzdxAH/IT62GRy0+Z5Ktbw1N+1eXMQvfFt1toCvV
	 i0kISKw2rzP2UmCm5eRQNr6FS4cI762ZC+uEHBDb7bS123EoqlrMlUmxzl61C74JKU3GA
	 DDZMMRwzkX5m2LIxq29R6BanGEzS0FpXu3XfxcNpcJThSFODJ0Wt8nOS4UQTmBxSQnifq
	 HUj1GdiItT6oqGyUq/q593GlFVIrlUsAcS7hrfHKCg41h7J0Q5ZW7+/iXnefCKgdY0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=JT8Rbe6DngQArPTFFujhHl7uA+6tAxOgTD9oJGeCeoE=;
	b=RMoYhr5HLt1q+gIVKFIaD/18NUO0TY7ldm9R4kBPP/PGwvKYCq68MNsLOHedFJHQHcfS
	 0ueWYM9+QqzR3IDm0sltVX3DHvo9JimZEsb50L5mEYNpKPVkdsAai1RNURyKUSPn05yiS
	 mabnHQHhRTCKvuj4AlDqsHZcp3WymEYqQF6ybChEiQ0Lh6ygVoht2p8wYL2Jm+nJN3X09
	 9PMhJ5me/T+QhU63bRsIFw0Q/SK0fi1KfjNI2pQ4oOueRPwy9pIQ6iAz4SMIgGNnx6RqD
	 Vo58+H+FIL5sBh1wKpmqun4Bky09/J67Yp4icv1znWbE5fFBEyw3cPnMEGLHENGvS8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=XrJKPdqW;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ZpsiRkxu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D65F606A31D;
	Thu, 17 Dec 2026 08:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D65F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=XrJKPdqW;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ZpsiRkxu
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNiHGS2431996;
	Thu, 17 Dec 2026 08:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=JT8Rbe6DngQArPTF
	FujhHl7uA+6tAxOgTD9oJGeCeoE=; b=XrJKPdqWBLLSPxkEb4onrGu22+dbbAPj
	cjkqRmXI4NQSoOCVfnosqzO7bDSCkSYuo+0oAIoHwX4cuggbuFpZTkpl9zvpD+h3
	kqaitnXS9/263i33Ihiz8d1IQTiZtKOzV46D215DybZOMh9oB+is6UIyIY9QbY9C
	4jz6n6QmZxbzHk8jQAL48Roi37fqz8iHCc2aIS91CqBLcfXXDIV1MWvD+SQHpuPm
	vdwMmmS3YHyiTWYZrxwr9D9ezOi9Hh7+xHsD0YfdjUhtjH/SnBm3PaNWBkN1jNxw
	m3F32iqxNTPKnbT6qIFIcUXzFMyQPYmSg83enDVzLU+w1GgGprARpA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgygb7p99-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:32:12 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7dAZj3259679;
	Thu, 17 Dec 2026 08:32:11 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013010.outbound.protection.outlook.com [40.93.196.10])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmbg21ggu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 08:32:11 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ceXjyrwLIc5P1zeMAPVHOXuRebHGPl9H3xkK5Bkj0ZsmbbimQbv7V0bsKLxEck0ral2NK3DTK0xL8N3KwDWv5PysTuXau20ewqTMcsrdRuiaLilXN5dFFxwTHP+eGOy5s5uwq0nPnf+NtaprOvTMQXrcHViaaDsXXwSk8fZZewge/W03j+290jZ+hZnanu92/FdNdNAnpPGwElyQ6/tCiOP6GkrEVIBhjRK11AOLgIQWebESaQwACrtagTmjpalyfjGhcGvDSqCLiLPXX934nAw3TUBRWyPJ2wY+VKtTNq7SszlRqRW2UzDPIoVnNkrCpT0iRoif10Xvhs3GmP+U5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JT8Rbe6DngQArPTFFujhHl7uA+6tAxOgTD9oJGeCeoE=;
 b=PZmngtZMmuHSs+6fYDizVlcjijxOke2Kp0tN+dW1f83QmlXvFByxZbjM/rQVNc54Uwj0FdttQYw+L01TV1ZEOsgif5ZJ3TQe2056/4OEvdH/CktI32M/rKWwZGJCCmdePFQHu/xCva9lKXvmEOJGJNhn31nQPVeTZ0Ravq8VOjxy55ka0Z7HebQG1hm2eKEBjmD0/hcfG9ws+9v7nFdbvAwZpElr7OmGolPYUKVwgrhgdaHhwyKd6/+2aJVsSuNQS6KszHMmD5ItcjaWIjRQXwnGb+ty8g6Ekel6ikfS4eofrQUnohckF4VLCdyXINCAPGEd/CLIm0i687qEZFsZmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JT8Rbe6DngQArPTFFujhHl7uA+6tAxOgTD9oJGeCeoE=;
 b=ZpsiRkxujGe943ZUmmmiwxnb6uB+ku8hTfPdV0QDHasr2loPt966Rb3WJR6UyaNRCbLpgYjWNTvTpXojNwgBCeTcs6e9ZleOoO6POedz5bzzfET5jrMcYXD5lQfm3vHufpgiRXAJO4q19Kbv8DjYUWS2zcrhoZ1xowtuBtp4X4g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by CH3PR10MB7305.namprd10.prod.outlook.com (2603:10b6:610:12e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:32:07 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:32:05 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-kbuild@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alan Maguire <almagui@kernel.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Omar Sandoval <osandov@osandov.com>, Petr Pavlu <petr.pavlu@suse.com>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 0/3] Include all global vars in vmlinux & module BTF
Date: Thu, 17 Dec 2026 00:31:56 -0800
Message-ID: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BL1P221CA0027.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:2c5::8) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|CH3PR10MB7305:EE_
X-MS-Office365-Filtering-Correlation-Id: 06851491-99fe-4249-ded9-08df5c183b34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|56012099006|261009221227099003|261009223027099003|6133799003|18002099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021135927099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A4xuwgcDgNLxgqe3HVVmdSJEAtO9rYRQltTFj334seafrXBSR1g+mbHMWbtB61OjmeOb1gQKrqNkOT9XUuOmUcgimXT426+vS4ypLzmebZHS4YD2SxhX+OhZNlX+VWhVodmB+77cw0GF2rY/6xatGe5uZOVDZmEHUWxy8ibnNtRTA2fCAnPTsmKTLh3TXdoq/O15Uhzp/FD9CpAyFWFN2BCLHsYFRKCe/bkE4nzyrbBv+tRkLBAqKq6sbGw6snMOkzKKWueK/c7wXkzaZBZv101OyCkD0H2Xm98IZ1se4g1y4SaccriyRFTWNgaIgoHc6OK7t3Xbn3orrPSPkaUGxKNoMJil04xGn/I5/61aBPwcufOA4j4Bla70ww9IntCgf20aisikmlzPB9uwNvHUPgf+Ky6G5WXPxA1B5tHZ5uRAgjTWX2AqejdIQRNWNu545FO2vxx9NnhuYeFeTwnHNrMkf6YqRCeo06IQM+WZ3K0Ow3ZrdAaBAvWDWJqG5XVja51EUB3+PRT02SHh5RpOtoQr4lFrcuY28OfUBirBZGQIU/MNzzRN5V9S1Euoyzn8cVfnXQjtPkl/YUil6NtSbd+xvYU6yw203QLSc7sMFV5638OdATZ5daOSdbPzlXtp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(18002099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T+VtM+aefwjBQg8xXlDR/+F659oFUai/b/Ri+jwJOiWuKvnuRVkGGWgDTr69?=
 =?us-ascii?Q?nVUDGbsUA6UYJh9ambboqvQ95i3ce21IM8yhsFsfKmT6Q/0V/M2hqTffE2ZR?=
 =?us-ascii?Q?HpSY+EzbG+7xobYHb+I4yG00zmR9P8Us7vCif4aoB6+ndamXr/nBRLxxxS8A?=
 =?us-ascii?Q?CeG2qLWdrgMCR4uSdzW8vyEdPGZmg7zUg/h81hLi2N4oUtNtEzzkXc4oulYc?=
 =?us-ascii?Q?g6auAARYHucKACbrpeZxbB04G5KV85rs/OdeAfyK6rUkUqrbOh81onGJ7XJA?=
 =?us-ascii?Q?1RQzWBr7NIZ+kBHqyVV/hfyhXW8uHStKCvYnoX/uWbtsAVx45IHUVOc4sbJt?=
 =?us-ascii?Q?CO2xRFG5vVsv7IVd+Xw6BAYYwXoynigcuMjuXwlJCK1UrR0dyAsRLU3UJLqB?=
 =?us-ascii?Q?n24wod7g99MMJp3cvYr01lwOMdtNwnM7+psKuGecW8ejLicGSU3W18oKE5KG?=
 =?us-ascii?Q?TwvOdkz7eMLAV4HWeC8D7RqZco65r4awZu8rBHmmyd7TBuJRD+omSM9IxTOG?=
 =?us-ascii?Q?r8n/P0hFLOYiVNTAT61yPgOZRNQdw7BvA3IvbfLXCNiFbpMIYSuo2uNAcUxp?=
 =?us-ascii?Q?9KMMdmWCyCKeELJtOpmY+MxEaI5VdIbhnISpo3PAnN5m8H4ydbSTgy8iNCNT?=
 =?us-ascii?Q?ACDbVXIYzK7fwQeXb+zizFklXxqNnTHlSKfGeAYBm+9fPAjn94Eg3b5j5f5J?=
 =?us-ascii?Q?8lx7bADbYqPpcMh53f79sm6tNfyGE+eOoLicaEnvKPL7SAnFPNngvDybZZoV?=
 =?us-ascii?Q?51UPBuVHNY7bMT2A+LpcqI4Lv8hPEFTFlR+sd/Ih7KY6112QzgfrZ7gbAp6L?=
 =?us-ascii?Q?0FGJ2yxfsXFBFMRcL9cgHJvOJ9IW/5R5jRyN1JH72uKbl9+eGRysMGpUDZWX?=
 =?us-ascii?Q?wonznyVazIcnOWg4VC726ao+BVQRYSu12OzA3PWwBToJ1Sl9TFlkrMSQPU7e?=
 =?us-ascii?Q?WkuYtth9qBNv5r9iDVrQzYb4WFXaRJNai5Hi40pvi5IdndwssOpBx9PM+j7q?=
 =?us-ascii?Q?GTCazUkBA0tvU040kVhEigyYOmvpxCc0v2jkLXT26MGhCKT1NnvoMrDiN4Ui?=
 =?us-ascii?Q?YVkwjIZHC+6Zmo8fVUKqqJZDfaST3Ec75200WlhFAyVAaHKv53gQY3viUrf0?=
 =?us-ascii?Q?amrEG+45fwtR1Gi5nuzgc2LdKfOJCidumN7V+INlkeDqFSAp4+sTMGagNviJ?=
 =?us-ascii?Q?rPS+yIrNdrEZvkUeiSJ7yUK01obuXR6bDIe4KJV/JwuDXOW8kygW0+zVmKdc?=
 =?us-ascii?Q?YrALCsyi81zcQjH9SPraracQFApI+FvT6FhOskHWnH2CDce1f5alj7pjGGhc?=
 =?us-ascii?Q?upMFFbUwMFomO2NVA53iFqApt9ZoU+c5/VC1NLZozGtF6l1z4ymeI0MFqNi7?=
 =?us-ascii?Q?p2K/1I8nh1YRL8A9HphSuuyEbZ46fKMLq/mEGDVr+AV4tjacXywt5lng33kU?=
 =?us-ascii?Q?mrCvq9uodYRnmiIylUav0CzZpavSxkM1Zfcte/FfHcUQZatIid5cqcE7kLbG?=
 =?us-ascii?Q?dBbiZJCi09YVhZYtWDan6mVqN19Lxt6fCrjAJ8ZAQp118GGBvXScpJmWdozF?=
 =?us-ascii?Q?i0/VgTiqCGat3i0t7Y0yPR4lM06HgBVRvyFYiLd8byjanWqy9duOou4IJhSR?=
 =?us-ascii?Q?aui/NwpviyzaJ39a4SfVBuXTxsI9stWfOMitlzrvilzIVYLKvoTbsBPwHfYw?=
 =?us-ascii?Q?JwKPOJrBX04peQEzSX31nf9Z1V2nnR5Kyf46IZKnTg7n37ykYfz33Wyj7sXO?=
 =?us-ascii?Q?5N6UQx55u1mRKqJbDVMU52vumvBA6Ow=3D?=
X-Exchange-RoutingPolicyChecked:
	GkCv+fcEQC0m0FMwFWyAzAIRRgmh5iUi8XtTY6jVNwiGcKnJ9LJ2EeP3x5TBdKSGUmekg8jq+ARllrh8wGplR6iaK0h08tdpGLgzS7VDs3Mm5axqq9P1L9UDfTDLkrN0hRnF9aMFKd5CC0d9R9jLL6sGnJlOil7fnfFgJUM4gAox3QrS+hkOZs53Qo2nAue2zRsVZMpAB7JxJG2SubjGotbfjCWa+y9gbBawnEfMwxCKyQPLhd20wQIiXtqWwwnHVvTF2t9lIdkF0GuhNYECQEtL3DvttVeO/WreAiE3VbQSwoJ5UW1jCMeVWg72M7Wuw7+QKim1u7k2iVUopmEcWQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HSqwSdchD5Jw9VEiRMfVLapwBmq6f/BIsFub2QlnUMCxxDvax7k2UqQRLpouFSLB0+Wmsgc7te9qjpWFnSsEMMsEbjwHjipbgg7k1EAaamVklgCjhbi8tJxT+4a9sO3mw4W3r7tyYw0wfcudGI3p1vECNAZtyzL22auZ5xKFsqG9mgi05xPn2AYKcoTwMZpAQ+S/zpuCI2Wq4kVGZ9EkZI2pcSX/DqwqWWAS7HdXwTF+qZnuQsaqRMndl8CPdUgWVqR6X5MLV2KB43G3KJxkFemFufyKcDqWeFUrBm6KKy24X0Y1GBqgPbO08Dvft127zUQhQny1XcTpn7Y3XTj3UMRwh+gwdOZ81lxcHNOo0A20IbzIQmBir5q2d92Gw0cAVdStEUmIR7o87UtygL0MZCUFXgZJV9lFrPzf8RsawEuoG9+0aqelxZ5sywgQYb1Qqggao76nq3Sv1gOcfVsYZ2V7iiyBKuanN5PhfqYZ3gY/6PIntkF5cOHN+3NX1eLWl7YnMkgDr2ANiatLKhbfdc71ZIpN0bwMb/1D+qEgM6mkFh9Is4xUAuj8p9/UNdCbpl6g9a5YMscLGojsY/qijhJwFCI6GwvYDkhp/MVkqQk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06851491-99fe-4249-ded9-08df5c183b34
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:32:05.5134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e0qUfYJLHMHT+6046vmUo9tfwnqwO/yPicoTSZ0uiq1EZ6SfHgP7kNPghpLPvjxUQha8XxV5JihjPxnsl2SQhKnetP8cCBFd1wF1j2/Ygy0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7305
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 adultscore=0 malwarescore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX4Cd3uzHnRZGN
 WbN40j5xCBQvOsKiOjwbsZI0YTxhJjZ/ufvQVXEyEavS+VT+sx2MLzJrA0Pv50glfE7fegqh+yp
 4ALzSZ/xGbC1SrWPlzOPDj4vTDCwEjWeAlh0W9/7mRu4aehmRt5PbWJGSVFlINIBnJgK+ON59U1
 EYbipdGEySz431UuTz9vdhZfItbEP5Ytvp9wtsokQrqVo5IZXaSjaxjcFtJnbhv2hsAkrvy9kvV
 sPMQsfGvylJwJaWjC5KEkiXsyuWrSTnI3q3UVzGjW1H3QEubdJ+qKDsvEPZY6CaEUa2TkjFEWPZ
 8sNG0gzZZRZby3LgcWLy8gjHViZBuC6phSYLu4sFbyZ7u2l9rbecN+DhP1fwoPk8GW5SNSzLN6e
 6BBGaTvHnY31zMQD9Is0u+O98KSkt6+BjmfGRR/MtwcsSotFYc0tiw+aBPjgfRNuS8+Lc0k7XBf
 cUEhwlKVF19glnrOjGTg0NX6p+uTSezwXNpACvjo=
X-Authority-Analysis: v=2.4 cv=d/5gWhjE c=1 sm=1 tr=0 ts=6b239e0c b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=NEAV23lmAAAA:8
 a=-_EOp7p_AAAA:8 a=k5-Uy_QGo74d6SCpGfsA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=cpbXmsUOlS4VOvFyDt8k:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092
X-Proofpoint-GUID: iLyRkv-IKMiQn9AHUuOkxmU--gIuYVSx
X-Proofpoint-ORIG-GUID: iLyRkv-IKMiQn9AHUuOkxmU--gIuYVSx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXyt9LouWO/LBv
 1y9IGocbn3KnrC7AY5t2IvB+2wKq6v2HihRQYzKrSfBnwZxodMDJacOFLCV2TMuPNr705A2Pk0K
 +oI/l3GK0PWP6w3L3RlQKsqfaVdvMNT4yP3eznF9AZzePY/KFujO

Hello all,

This is v2 of the patches to introduce global variables in kernel BTF.

Changes since v1 [1]:
- Eliminate the separate module for BTF global variables. Move them into
  the main BTF, with a boolean Kconfig controlling generation.
- Drop the generation of DATASECs for global variables. (But of course,
  retain the percpu datasec.)

That second bullet point is worth going into a bit more detail on.
Global variables are NOT guaranteed to be unique by name.

1. Non-static globals are indeed unique within an ELF file, enforced by
the linker. However, their names may collide across modules. This is
generally fine; you normally know which module your variable is in.
(Though it gets tricky across distros: some tristates are "m" in one
distro and "y" elsewhere.)
2. Static globals are only unique within their CU. So there can be many
static VARs of the same name in an ELF object like vmlinux. They can
even share the name of a non-static global!

Kallsyms contains symbols for all these variables (assuming
CONFIG_KALLSYMS_ALL is enabled, which it almost always is [5]). However
we can't know *which* symbol a VAR corresponds to, in the case of a name
collision. A DATASEC can resolve that ambiguity, but only if you know
the memory address of the variable you care about. While I care very
deeply about resolving this ambiguity, I also have several years of
experience using CTF with drgn for debugging. CTF has this same
ambiguity, and it has not impacted our debugging experience. Thus, I
think that the DATASECs are not worth the extra 300-500KB they add to
the vmlinux BTF. I've dropped them from the series and would like to
merge this as-is. Separately, I'll be looking into a BTF extension to
help resolve the ambiguity fully, by annotating ambiguous VARs with
their CU name.

One more note: Patch 1 is the completion of the pending ".inline" ->
".extra" rename, which was started in "bpf: rename sysfs BTF .inline to
.extra" for v7.4 [2]. I decided to include that in this series since the
subsequent patches depend on it. Feel free to pick that separately. Per
Nathan Chancellor's recommendation on v1 of the rename [3], I've made
CONFIG_DEBUG_INFO_BTF_INLINE transitional, and per Nicolas Schier's
recommendation, I've kept the vmlinux.BTF.inline .gitignore entry and
added a line to scripts/remove-stale-files.

BTF Size:

Similar to v1, I've done a comparison of BTF sizes between GLOBAL={n,y}.
I used a Fedora v7.4-rc config as a base, which contained 5,131 modules.
The overall increase in vmlinux BTF size was around 24%, or 1.7MB.

Object           GLOBAL=n     GLOBAL=y      Change  Change %
------------  -----------  -----------  ----------  --------
vmlinux         7,121,169    8,836,707  +1,715,538   +24.09%
Module total  101,818,145  107,253,986  +5,435,841    +5.34%

Top 5 modules by byte change
Module                                 Baseline  Comparison    Change  Change %
------------------------------------  ---------  ----------  --------  --------
fs/xfs/xfs.ko                           631,753     942,598  +310,845   +49.20%
drivers/gpu/drm/amd/amdgpu/amdgpu.ko  3,412,446   3,605,142  +192,696    +5.65%
fs/ocfs2/ocfs2.ko                       222,335     333,816  +111,481   +50.14%
drivers/gpu/drm/xe/xe.ko                638,773     731,337   +92,564   +14.49%
net/wireless/cfg80211.ko                358,937     451,474   +92,537   +25.78%

A few modules' BTF actually shrank due to new strings in the vmlinux
BTF which they could use! But that effect is too small to bother
showing.

Testing:

I used the same Fedora configurations for testing. I booted them and
used the current state of my drgn BTF pull request [4] (eeb4bc61 ("cli:
Add a -B convenience flag")). I ran a variety of drgn's contrib scripts
using the provisional "-B" BTF flag, and all worked great!

[1]: v1: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.brennan@oracle.com/
[2]: https://lore.kernel.org/bpf/179729820416.3783616.5740266014298091556.git-patchwork-notify@kernel.org/
[3]: https://lore.kernel.org/bpf/20261211184657.924216-1-stephen.s.brennan@oracle.com/
[4]: drgn BTF PR: https://github.com/osandov/drgn/pull/625
[5]: https://oracle.github.io/kconfigs/?config=UTS_RELEASE&config=KALLSYMS_ALL

Stephen Brennan (3):
  bpf: rename various "inline" references to "extra"
  resolve_btfids: drop non-percpu DATASEC
  bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL

 .gitignore                            |   1 +
 Makefile                              |   2 +-
 include/asm-generic/vmlinux.lds.h     |  26 ++--
 include/linux/btf.h                   |   2 +-
 include/linux/module.h                |   6 +-
 kernel/bpf/Makefile                   |   2 +-
 kernel/bpf/btf.c                      | 170 +++++++++++++-------------
 kernel/bpf/btf_vmlinux_extra.c        |  29 +++++
 kernel/bpf/btf_vmlinux_inline.c       |  29 -----
 kernel/module/main.c                  |  10 +-
 lib/Kconfig.debug                     |  27 +++-
 scripts/Makefile.btf                  |  12 +-
 scripts/Makefile.modfinal             |   6 +-
 scripts/Makefile.vmlinux              |   1 +
 scripts/gen-btf.sh                    |  36 +++---
 scripts/link-vmlinux.sh               |   4 +-
 scripts/package/kernel.spec           |   4 +-
 scripts/remove-stale-files            |   2 +
 tools/bpf/resolve_btfids/btf_colors.c |  68 ++++++-----
 tools/bpf/resolve_btfids/btf_colors.h |   3 +-
 tools/bpf/resolve_btfids/main.c       |  82 ++++++++-----
 tools/testing/selftests/bpf/config    |   2 +-
 22 files changed, 295 insertions(+), 229 deletions(-)
 create mode 100644 kernel/bpf/btf_vmlinux_extra.c
 delete mode 100644 kernel/bpf/btf_vmlinux_inline.c


base-commit: c37bbddc046e38709f759f9f2fab4bf7c5c99be2
-- 
2.52.0

